
### 🚿 Structured annotations:


**#|** A lightweight, dynamic metadata layer for source code,  
**#|** using inline anchors to form an structured knowledge system. 

&nbsp;

Evolving code:  
```python
struct MyStruct:
  def foo():
    #| question: why ..? | tag: GPU
    @parameter
    if bar:
      #| todo: integrate that new feature here | priority: high
      #| bug: aligned pointer | os: mac | issue: 123 
```
🧭🧠 Navigate ideas from the side-pannel while coding:
```python
#| MyStruct
struct MyStruct:
  def foo():
    #| 🔄 The update method | desc: temporary workaround
    @parameter
    if bar:
      #| before commit: fix that 🤗🚧
      ...
def bar():
  #| 🔸There could be an bug here | tag: ui
#| ai_prompt: what do you think of this ? | id: 1
```


&nbsp;

**Description:**  
Thoughts, tools and code can share the same context.  
The nested nature of scopes organizes theses naturally, in an navigable way.  
An simple `key:value` format can store anything in an query-able way.  
Things are just anchored, `gd` an idea, task, bug issue or anything in the tree.

**Why:**  
When things are organized, we can navigate progressively.  
It makes it possible to filter and show things only when needed.  
But the most important thing is that the outer and inner contexts are preserved.  

**Can it scale?**  
- This idea seem to support isolation of change  
A change to something inside don't need another change on the outside, for example.  
- Can support sub-interfaces and validation  
- Re-organizes automatically  

**Who is it for?**  
Anybody who'd like to leave thoughts along code in the same navigable tree.  

&nbsp;

---

&nbsp;

### Structured automatically by code indentation
Designed for indentation based programming languages (🔥Mojo, 🐍Python, ...).  
Bookmarks and code co-exists in the same semantic tree.  
Other languages can probably make it work too!

### Approachable
`.md` for expressivity and readability.  
Inline to get started quickly.

### Navigate code by ideas and goals

### Bookmarks as code anchors
Don't depend on line numbers.

### Designed like an spec
Create tools around the data, not depending on this one.

### Storage: inline, `.md`, both
Keep the screen unclutered.  
show data only when needed.  
Inline and markdown are merged.

### Dynamic, extensible, feature agnostic
Any `key: value`.

### Progressive adoption
Start with one bookmark.    
↗ existing codebase    
↘ new codebase  

### Progressive complexity
Navigate nested contexes trough `collapsible headers`.  

- bookmark
  - name ➫ *navigation, outline pannel, choose what !*  
  - notes ➫ *context, ideas*  
  - tasks ➫ *prioritize, scheduling, todos*  
    - assigned ➫ *team work*  
  - link_to ➫ *visualization, navigate to other bookmarks (ideas navigation)*  
  - ressources ➫ *videos, links*    
  - issues ➫ *track, prioritize, assign, date, automatize*  
  - tags ➫ *filter by context*  
  - ..any key:any value.. ➫ **any feature**

### Temporary bookmarks for **incremental** builders  
Navigate the current patch context with scoped annotations:
- `#? Integrate pointers`  
- `#? todo: check VariadicPack | when: before commit`  

Theses can be removed easily,  
that is the power of structured annotations !


&nbsp;

# ▶️ Example

`/myfile.py`  
```python
module MyModule:
    #| Merge with MyModule2 ? | type: idea
    class MyClass:
        #| MyMethod | infos: temporary workaround
        method MyMethod():
            #| issues | values: 123, 456
            #| GPU support | Manager: Bob | type: task | status: started | timeline: Q3 2025
        #| Add overload | type: TODO | blocked_by: MyModule3.foo
```

`/metadata/myfile.py/GPU support.md` 
```markdown
# summary
Optimize this, but keep in mind that
...
...

# ideas
Change initializer to `SIMD`? pre-process in parallel while..

# motivations
A lot of code depend on this
```

---

&nbsp;

# 🧰 Tooling example
An [small implementation](./example_implementation.lua) for Neovim:

<img src="./structured_annotations.gif" />  

Amazingly, **30 lines of lua** and an **simple idea** can help a lot!

&nbsp; 

---

# 🎉

If peoples show interest in this,
let's build ui's, integrations and cli's.  
**feel free to build tools around the idea if you like it!**

---

