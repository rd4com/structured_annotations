# This is just an non-working example on annotating, not for running!

from utils import Variant
from pathlib import Path

struct Node:
    def __init__(self, name, type_, indent=-1):
        self.name = name
        self.type = type_  # 'folder', 'file', 'meta'
        self.indent = indent
        self.children = []
        self.meta = {}
        self.line = None

#| variant structs
@fieldwise_init
struct metadata(Movable&Copyable):
    #| add more fields
    var value: String
@fieldwise_init
struct datagroup(Movable&Copyable):
    var value: String
@fieldwise_init
struct datapath(Movable&Copyable):
    var value: String

alias value_variant = Variant[metadata, datagroup, datapath]
#| 🌴 TreeNode
struct TreeNode(Movable&Copyable):
    var nested: List[Self]
    var value: value_variant
    fn __init__(out self, owned value: value_variant):
        self.nested = List[Self]()
        self.value = value^
    fn append(mut self, owned arg: value_variant):
        self.nested.append(TreeNode(arg^))
    #| check variant type 
    fn __getitem__[T: Copyable&Movable](self)->Bool:
        #| todo_variant_check | task: change | assigned: bob 
        return self.value.isa[T]()
    #| 🔁 Update function | desc:"it should just do that"
    fn update_self(mut self):
        #| track_issues | issues: 123, 456 | last update: 2025
        if self[metadata]:
            print("metadata")
        elif self[datapath]:
            print("datapath")
        elif self[datagroup]:
            #| try block
            try:
                var p = Path(self.value[datapath].value).read_text().splitlines()
                var idx = 0
                while idx < len(p):
                    #| There could be a bug here | type: note
                    var current_element = p[idx].lstrip()
                    var current_indent = len(p[idx]) - len(p)
                    if current_element.startswith("#|"):
                        self.value[metadata].value = String(current_element.rstrip())
                    idx+=1
                    idx +=1
            except:
                #| exception handling | status: to be done | priority: high
                ...

#| main
def main():
    #| initialize tree
    var Tree = TreeNode(datagroup("app.mojo"))
    #| update tree
    Tree.update_self()
