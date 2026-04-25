module derive;

macro derive(...) <Type> @const @builtin {
  var $out = "";
  $for int $i = 0; $i < $vacount; $i++:
    $out +++= $eval($stringify($vaarg[$i]))(Type);
  $endfor
  return $out;
}
