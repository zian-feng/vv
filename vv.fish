functions -e vv 2>/dev/null

function vv
  if set -q VIRTUAL_ENV
    deactivate
    return
  end

  if test -f ".venv/bin/activate.fish"
    source ".venv/bin/activate.fish"
    return
  end

  echo "vv: no .venv/bin/activate.fish found" >&2
  return 1
end
