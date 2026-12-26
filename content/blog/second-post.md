+++
title = "Second Post"
description = "Shows a code block and the badges of the theme."
date = 2025-01-02

[taxonomies]
tags = ["Code", "Text"]
+++

## Code

```python
def greet(name: str) -> str:
    """Return a friendly greeting."""
    return f"Hello {name}!"
```

## Badges

{% <badge_info icon={true}> %}Info{% </badge_info> %}
{% <badge_success icon={true}> %}Success{% </badge_success> %}
{% <badge_primary> %}Primary{% </badge_primary> %}
