#| get metadata tree
def get_entries(base):
    root = Entry(name=base)

    #| recursive function
    def recurse_function(data, outer):
        for item in data:
            if item.is_x():
                node = Entry(name=item.name)
                outer.nested.append(node)
                # do recursive
                recurse(item, node)
                #| task: add feature | when: Q3 2025
                #| task: add feature | when: Q3 2025

    #| do first (not recurse yet)
    recurse_function([], root)
    return root

#| Add feature y | assigned: bob | priority: high | type: task
