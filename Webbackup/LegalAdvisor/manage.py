#!/usr/bin/env python
import os
import sys
import collections
import collections.abc

collections.Iterator = collections.abc.Iterator
collections.Mapping = collections.abc.Mapping
collections.MutableMapping = collections.abc.MutableMapping
collections.Sequence = collections.abc.Sequence

if __name__ == "__main__":
    os.environ.setdefault("DJANGO_SETTINGS_MODULE", "LegalAdvisor.settings")
    try:
        from django.core.management import execute_from_command_line
    except ImportError as exc:
        raise ImportError(
            "Couldn't import Django. Are you sure it's installed and "
            "available on your PYTHONPATH environment variable? Did you "
            "forget to activate a virtual environment?"
        ) from exc
    execute_from_command_line(sys.argv)
