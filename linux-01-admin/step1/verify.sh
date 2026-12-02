#!/bin/bash
id alice | grep -q hpcusers && chage -l alice | grep -Eq "^Maximum.*: 90$" && [ "$(stat -c "%a %G" /shared/projects)" = "2770 hpcusers" ]
