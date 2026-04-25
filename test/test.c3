module derive;

macro String to_string($Type) {
  var $method = @sprintf("fn String %s.to_string(&self) {", $Type::name);

  $method +++= @sprintf("return string::tformat(`(%s) { ", $Type::name);
  $foreach $i, $member : $Type::members:
    $method +++= @sprintf(`.%s = `, $member.name);
    $switch $member.type:
      $case char:
        $method +++= "'%c'";

      $case short:
      $case int:
      $case long:
      $case uint:
      $case ulong:
      $case int128:
      $case float:
      $case double:
        $method +++= "%d";

      $case String:
        $method +++= `"%s"`;

      $default:
        $method +++= "%s";
    $endswitch

    $if $i != $Type::members.len - 1:
      $method +++= ", ";
    $endif
  $endforeach
  $method +++= " }`";

  $foreach $member : $Type::members:
    $method +++= @sprintf(`, $defined(self.%s.to_string()) ??? self.%s.to_string() : self.%s`, $member.name, $member.name, $member.name);
  $endforeach

  $method +++= "); }";

  return $method;
}


module test;
import derive;
import std::io;

$expand(derive{Person}(to_string));
struct Person {
  String name;
  int age;
}

$expand(derive{Cat}(to_string));
struct Cat {
  String name;
  int age;
  Person* owner;
}



fn void test_derive() @test {
  Person p = { .name = "John", .age = 33 };
  Cat sharpie = { .name = "Sharpie", .age = 5, .owner = &p };
  io::printfn(p.to_string());
  io::printfn(sharpie.to_string());
  assert(p.to_string() == `(Person) { .name = "John", .age = 33 }`);
  assert(sharpie.to_string() == `(Cat) { .name = "Sharpie", .age = 5, .owner = (Person) { .name = "John", .age = 33 } }`);
}

