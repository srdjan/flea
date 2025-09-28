namespace Todo

use Flea/VNode
use Flea/Core
use Flea/Runtime
use Flea/Effects/Dispatch.Dispatch
use Flea/Handlers/DispatchQueue
use Flea/Handlers/UiTui

type alias Model = { items: List[String] }

enum Msg { case Add(String); case Remove(Int) }

def init(): Model = { items = Nil }

def update(msg: Msg, m: Model): Model =
  match msg {
    case Msg.Add(txt) => { m with items = List.append(m.items, txt) }
    case Msg.Remove(ix) => { m with items = List.removeAt(ix, m.items) }
  }

def view(m: Model): VNode =
  VNode.el("div", Map.empty(), List(
    VNode.text("TODOs:\n" + String.concat(map((s) -> "- " + s + "\n", m.items)))
  ))

def main(): Unit \ IO =
  let prog = Core.program(init, update, view);
  let q = DispatchQueue.newQueue[Msg]();
  Runtime.run(prog, Nil)
    |> DispatchQueue.withDispatch(q)
    |> UiTui.withUiTui
