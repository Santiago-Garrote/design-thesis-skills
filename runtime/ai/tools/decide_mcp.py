#!/usr/bin/env python3
"""The thesis MCP server: asks me a decision card as a form, with as many options as it has (ai/gate.md, *Asking*).

Wired in .mcp.json as the `thesis` server; its one tool is `ask`. It checks the card against
ai/spec/decision-card.schema.json, opens an elicitation form in Claude Code (the choice, and a field for my
own words), and returns what I chose. It decides nothing and writes nothing: the gate records the decision.
Standard library only, so it runs wherever the AI log hooks run.

    python3 ai/tools/decide_mcp.py           # serve over stdin/stdout
    python3 ai/tools/decide_mcp.py --test    # check the cards and forms it builds
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
# In a project the method and its runtime are one tree; in the skill's repository the method is beside the runtime.
SCHEMA = next(p for p in (ROOT / "ai" / "spec" / "decision-card.schema.json",
                          ROOT.parent / "workflow" / "ai" / "spec" / "decision-card.schema.json") if p.is_file())
EXPLAIN = "Explain it more first"
MAX_OPTIONS = 12  # beyond this a list stops being a choice I can weigh: split it in two steps (ai/gate.md)


def card_problems(card) -> list:
    """What makes a card unaskable: the schema's rules that matter for asking, checked without a library."""
    problems = []
    if not isinstance(card, dict):
        return ["the card is not an object"]
    for key in ("situation", "why_it_matters", "question", "options"):
        if not card.get(key):
            problems.append(f"missing {key}")
    if card.get("question") and not str(card["question"]).rstrip().endswith("?"):
        problems.append("the question must end with a question mark")
    options = card.get("options") or []
    if not isinstance(options, list) or len(options) < 2:
        problems.append("a card needs at least two options")
        return problems
    if len(options) > MAX_OPTIONS:
        problems.append(f"{len(options)} options: more than {MAX_OPTIONS} is not a choice; split it into two steps (ai/gate.md)")
    labels = [str(o.get("label", "")).strip() for o in options if isinstance(o, dict)]
    if len(labels) != len(options) or not all(labels):
        problems.append("every option needs a label")
    if len(set(labels)) != len(labels):
        problems.append("two options have the same label")
    if any(len(l) > 40 for l in labels):
        problems.append("an option's label is longer than 40 characters: put the rest in its description")
    if EXPLAIN in labels:
        problems.append(f"'{EXPLAIN}' is added by the tool: leave it out")
    if any(not str(o.get("description", "")).strip() for o in options if isinstance(o, dict)):
        problems.append("every option needs a description: what choosing it means")
    if sum(1 for o in options if isinstance(o, dict) and o.get("recommended")) > 1:
        problems.append("at most one option is recommended")
    return problems


def form(card):
    """(message, requestedSchema) of the elicitation: the card in plain words, then the choice and my own words."""
    options = sorted(card["options"], key=lambda o: not o.get("recommended"))  # the recommended one first
    lines = [card["situation"].strip(), "", f"Why it matters: {card['why_it_matters'].strip()}"]
    ex = card.get("examples") or {}
    if ex.get("lets_in") or ex.get("keeps_out"):
        lines += ["", "Examples:"]
        if ex.get("lets_in"):
            lines.append(f"- Lets in: {ex['lets_in'].strip()}")
        if ex.get("keeps_out"):
            lines.append(f"- Keeps out: {ex['keeps_out'].strip()}")
    lines += ["", card["question"].strip(), ""]
    for i, o in enumerate(options, 1):
        mark = " (recommended)" if o.get("recommended") else ""
        lines.append(f"{i}. {o['label']}{mark}: {o['description'].strip()}")
        if o.get("why_recommended"):
            lines.append(f"   Why recommended: {o['why_recommended'].strip()}")
    lines.append(f"{len(options) + 1}. {EXPLAIN}: I'll explain what this decides, with examples, and ask again.")
    choices = [{"const": o["label"], "title": f"{i}. {o['label']}" + (" (recommended)" if o.get("recommended") else "")}
               for i, o in enumerate(options, 1)]
    choices.append({"const": EXPLAIN, "title": f"{len(options) + 1}. {EXPLAIN}"})
    if card.get("multi_select"):
        choice = {"type": "array", "title": "Your choice (one or more)", "minItems": 1, "items": {"anyOf": choices}}
    else:
        choice = {"type": "string", "title": "Your choice", "oneOf": choices}
    note = {"type": "string", "title": "In your words (optional)",
            "description": "Why you chose it, or what to change: recorded in the decision file as your words."}
    return "\n".join(lines), {"type": "object", "properties": {"choice": choice, "note": note}, "required": ["choice"]}


class Server:
    def __init__(self, inp=sys.stdin, out=sys.stdout):
        self.inp, self.out, self.next_id, self.can_ask = inp, out, 0, False

    def send(self, msg):
        self.out.write(json.dumps(msg) + "\n")
        self.out.flush()

    def reply(self, id_, result=None, error=None):
        self.send({"jsonrpc": "2.0", "id": id_, **({"error": error} if error else {"result": result})})

    def elicit(self, message, schema):
        """Ask the client to show the form, and wait for its answer (handling nothing else meanwhile)."""
        self.next_id += 1
        rid = f"ask-{self.next_id}"
        self.send({"jsonrpc": "2.0", "id": rid, "method": "elicitation/create",
                   "params": {"mode": "form", "message": message, "requestedSchema": schema}})
        for line in self.inp:
            msg = json.loads(line)
            if msg.get("id") == rid and "method" not in msg:
                if "error" in msg:
                    raise RuntimeError(msg["error"].get("message", "the client refused the form"))
                return msg["result"]
            if "method" in msg and "id" in msg:  # a request while waiting: answer it as busy
                self.reply(msg["id"], error={"code": -32000, "message": "busy asking a question"})
        raise EOFError("the client closed the connection while the form was open")

    def ask(self, card):
        problems = card_problems(card)
        if problems:
            return {"isError": True, "content": [{"type": "text", "text": "Not asked, the card has problems: " + "; ".join(problems)}]}
        if not self.can_ask:
            return {"isError": True, "content": [{"type": "text", "text": "This client cannot show forms (no elicitation support): "
                                                  "ask with AskUserQuestion instead, splitting cards of more than four options (ai/gate.md)."}]}
        message, schema = form(card)
        answer = self.elicit(message, schema)
        action, content = answer.get("action"), answer.get("content") or {}
        choice = content.get("choice")
        chosen = choice if isinstance(choice, list) else ([choice] if choice else [])
        result = {"action": action, "chosen": chosen, "note": (content.get("note") or "").strip(),
                  "explain": EXPLAIN in chosen}
        if action != "accept":
            text = "I closed the form without choosing: nothing is decided; ask me what I want to do."
        elif result["explain"]:
            text = "I asked for more: explain the decision again from the start, with examples (ai/gate.md, step 2a), then ask this card again."
        else:
            text = "Chosen: " + "; ".join(chosen) + (f". My words: {result['note']}" if result["note"] else ". No words of mine.")
        return {"content": [{"type": "text", "text": text}], "structuredContent": result}

    def handle(self, msg):
        method, id_ = msg.get("method"), msg.get("id")
        if method == "initialize":
            self.can_ask = "elicitation" in (msg.get("params", {}).get("capabilities") or {})
            self.reply(id_, {"protocolVersion": msg.get("params", {}).get("protocolVersion", "2025-06-18"),
                             "capabilities": {"tools": {}}, "serverInfo": {"name": "thesis", "version": "1"}})
        elif method == "tools/list":
            schema = json.loads(SCHEMA.read_text(encoding="utf-8"))
            schema.pop("$schema", None), schema.pop("$id", None)
            self.reply(id_, {"tools": [{
                "name": "ask",
                "description": "Ask me one decision card as a form and return what I chose (ai/gate.md). Any number of options from 2 to "
                               f"{MAX_OPTIONS}; '{EXPLAIN}' is added as the last. Gates only: agents return cards to the skill instead.",
                "inputSchema": schema}]})
        elif method == "tools/call":
            name, args = msg["params"].get("name"), msg["params"].get("arguments") or {}
            if name != "ask":
                self.reply(id_, error={"code": -32602, "message": f"no tool {name}"})
                return
            try:
                self.reply(id_, self.ask(args))
            except Exception as e:  # a broken form must not hang the gate
                self.reply(id_, {"isError": True, "content": [{"type": "text", "text": f"The form failed: {e}. Ask with AskUserQuestion instead."}]})
        elif method == "ping":
            self.reply(id_, {})
        elif id_ is not None and method:
            self.reply(id_, error={"code": -32601, "message": f"unknown method {method}"})

    def serve(self):
        for line in self.inp:
            if line.strip():
                self.handle(json.loads(line))


def _test():
    import io
    card = {"target": "sls/1-protocol/criteria.md", "situation": "The skeptic says a criterion lets in papers on the topic, not the claim.",
            "why_it_matters": "It decides about a hundred papers.", "question": "What should the criterion require?",
            "examples": {"lets_in": "Patterson and Ditzel (1980): argues against the claim directly.", "keeps_out": "Iverson (1980): the topic only."},
            "options": [{"label": f"Option {i}", "description": f"What option {i} means.", "edits": [], "recommended": i == 3} for i in range(1, 7)]}
    failed = 0

    def ok(name, cond):
        nonlocal failed
        failed += not cond
        print(f"{'ok  ' if cond else 'FAIL'} {name}")

    ok("a six-option card is askable", card_problems(card) == [])
    message, schema = form(card)
    titles = [c["title"] for c in schema["properties"]["choice"]["oneOf"]]
    ok("seven choices, explain last", len(titles) == 7 and titles[-1].endswith(EXPLAIN))
    ok("the recommended one first", titles[0] == "1. Option 3 (recommended)")
    ok("examples in the message", "Lets in: Patterson" in message and "Keeps out: Iverson" in message)
    ok("a free-text field for my words", schema["properties"]["note"]["type"] == "string")
    ok("one option is refused", any("two options" in p for p in card_problems(dict(card, options=card["options"][:1]))))
    ok("too many options are refused", any("split" in p for p in card_problems(dict(card, options=card["options"] * 3))))
    ok("a question without ? is refused", any("question mark" in p for p in card_problems(dict(card, question="Pick one"))))

    # a whole exchange: the client supports forms and I pick option 3 with a note
    answers = io.StringIO(json.dumps({"jsonrpc": "2.0", "id": "ask-1", "result": {"action": "accept",
                                      "content": {"choice": "Option 3", "note": "the premise, not the topic"}}}) + "\n")
    out = io.StringIO()
    s = Server(answers, out)
    s.handle({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {"elicitation": {}}}})
    s.handle({"jsonrpc": "2.0", "id": 2, "method": "tools/call", "params": {"name": "ask", "arguments": card}})
    sent = [json.loads(l) for l in out.getvalue().splitlines()]
    ok("it opens a form", any(m.get("method") == "elicitation/create" for m in sent))
    res = sent[-1]["result"]["structuredContent"]
    ok("it returns my choice and words", res["chosen"] == ["Option 3"] and res["note"] == "the premise, not the topic")
    s2 = Server(io.StringIO(""), io.StringIO())
    s2.handle({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}})
    ok("without form support it says to fall back", "AskUserQuestion" in s2.ask(card)["content"][0]["text"])
    print(f"{11 - failed} of 11 passed")
    return 1 if failed else 0


if __name__ == "__main__":
    if sys.argv[1:2] == ["--test"]:
        sys.exit(_test())
    Server().serve()
