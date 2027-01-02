/* A pure-C host that reads and stores the variables of a program that are no
   object's. A value the variable holds is stored and compiled code reads it;
   one of another type raises TypeError and leaves the variable as it was. */
#include <stdio.h>
#include <string.h>
#include "v.h"

static sp_RbVal str(const char *s) { return sp_box_str_new(sp_str_from_bytes(s, (sp_int)strlen(s))); }

typedef struct { int id; const char *name; sp_RbVal v, out; int rc; } var_t;
static void set_body(void *p) { var_t *s = (var_t *)p; s->rc = sp_ext_var_set(s->id, s->name, s->v); }
static void call_body(void *p) {
  var_t *s = (var_t *)p;
  s->rc = sp_ext_send(sp_box_class((sp_Class){ s->id, 0 }), s->name, 0, NULL, &s->out);
}

static void set(int id, const char *name, sp_RbVal v) {
  SP_GC_ROOT_RBVAL(v);
  var_t s = { id, name, v, sp_box_nil(), 9 };
  const char *cls = 0, *msg = 0;
  printf("%s = %s: ", name, v.tag == SP_TAG_OBJ && v.cls_id >= 0 ? "an object" : sp_poly_inspect(v));
  if (Init_ext_vars_try(set_body, &s, &cls, &msg)) printf("%s: %s, ", cls, msg);
  else if (s.rc != 1) printf("answers %d, ", s.rc);
  sp_RbVal now = sp_box_nil();
  SP_GC_ROOT_RBVAL(now);
  int has = sp_ext_var_get(id, name, &now);
  if (!has) printf("none\n");
  else printf("%s\n", now.tag == SP_TAG_OBJ && now.cls_id >= 0 ? "an object" : sp_poly_inspect(now));
}
static void call(int id, const char *name) {
  var_t s = { id, name, sp_box_nil(), sp_box_nil(), 0 };
  const char *cls = 0, *msg = 0;
  printf("  %s: ", name);
  if (Init_ext_vars_try(call_body, &s, &cls, &msg)) printf("%s: %s\n", cls, msg);
  else printf("%s\n", sp_poly_inspect(s.out));
}
static int of(const char *method) {
  for (int id = 0; id < 64; id++)
    for (const sp_ext_method *t = sp_ext_methods(id); t && t->name; t++)
      if (!strcmp(t->name, method)) return id;
  return -2;
}
static void names(const char *what, int id) {
  printf("%s:", what);
  for (const char *const *p = sp_ext_var_names(id); p && *p; p++) printf(" %s", *p);
  printf("\n");
}

int main(void) {
  Init_ext_vars();
  SP_GC_SAVE();
  int vars = of("globals"), base = of("shared"), sub = of("sub_shared");
  names("main and globals", -1);
  names("Vars", vars);
  names("Base", base);
  names("Sub", sub);
  names("no class", 9999);
  sp_RbVal nil = sp_box_nil(), item = nil;
  SP_GC_ROOT_RBVAL(item);
  sp_ext_var_get(-1, "$item", &item);
  call(vars, "globals");
  set(-1, "$count", sp_box_int(41));
  set(-1, "$count", str("s"));
  set(-1, "$count", sp_box_float(1.5));
  set(-1, "$count", nil);
  set(-1, "$tally", sp_box_int(42));
  call(vars, "near");
  set(-1, "$limit", sp_box_int(9223372036854775807LL));
  call(vars, "near");
  set(-1, "$ratio", sp_box_int(4));
  set(-1, "$ratio", sp_box_bigint(sp_bigint_pow(sp_bigint_new_int(2), 70)));
  set(-1, "$ratio", str("s"));
  set(-1, "$name", str("abcde"));
  set(-1, "$name", sp_box_sym(sp_sym_intern("abc")));
  set(-1, "$name", nil);
  set(-1, "$mode", sp_box_sym(sp_sym_intern("off")));
  set(-1, "$mode", str("off"));
  set(-1, "$debug", sp_box_bool(1));
  set(-1, "$debug", sp_box_int(0));
  sp_IntArray *ia = sp_IntArray_new();
  SP_GC_ROOT(ia);
  sp_IntArray_push(ia, 5); sp_IntArray_push(ia, 6);
  set(-1, "$list", sp_box_int_array(ia));
  set(-1, "$words", sp_box_int_array(ia));
  call(vars, "elements");
  set(-1, "$list", sp_box_int_array(sp_IntArray_new()));
  sp_PolyArray *pa = sp_PolyArray_new();
  SP_GC_ROOT(pa);
  set(-1, "$words", sp_box_poly_array(pa));
  call(vars, "elements");
  sp_PolyArray_push(pa, nil);
  set(-1, "$words", sp_box_poly_array(pa));
  call(vars, "elements");
  set(-1, "$list", sp_box_int_array(ia));
  set(-1, "$list", nil);
  set(-1, "$table", sp_box_int_array(ia));
  set(-1, "$item", sp_box_int(1));
  set(-1, "$item", nil);
  set(-1, "$item", item);
  set(-1, "$maybe", str("yes"));
  set(-1, "$maybe", nil);
  set(-1, "$mixed", str("any"));
  set(-1, "$nothing", sp_box_int(1));
  call(vars, "globals");
  set(-1, "@total", sp_box_int(20));
  set(-1, "@label", str("xy"));
  set(-1, "@label", sp_box_int(1));
  set(-1, "@never", str("set"));
  call(vars, "main");
  call(vars, "own");
  set(vars, "@hits", sp_box_int(50));
  set(vars, "@hits", str("s"));
  set(vars, "@tag", str("long"));
  set(vars, "@tag", nil);
  set(vars, "@items", sp_box_int_array(ia));
  set(vars, "@on", sp_box_bool(0));
  set(vars, "@late", sp_box_int_array(ia));
  set(vars, "@late", nil);
  call(vars, "own");
  set(vars, "@@seen", sp_box_int(70));
  set(vars, "@@seen", sp_box_bool(1));
  set(vars, "@@seen", nil);
  set(vars, "@@last", str("four"));
  call(vars, "cvars");
  call(vars, "bump");
  set(-1, "$count", sp_box_int(1));
  call(vars, "cvars");
  call(vars, "unset");
  set(-1, "$option", sp_box_int(1));
  set(vars, "@cfg", str("c"));
  call(vars, "unset");
  set(base, "@@shared", sp_box_int(9));
  call(base, "shared");
  call(sub, "sub_shared");
  set(sub, "@@shared", sp_box_int(1));
  set(base, "@level", str("any"));
  call(base, "now");
  call(sub, "now");
  int own = of("own_opt");
  set(own, "@opt", sp_box_int(1));
  call(own, "own_opt");
  static const char *const consts[] = { "LIMIT", "UNREAD", "Lim", "Lim::MAX", "Lim::GIVEN", "Lim::Row", "Lim::OPT", "Lim::BY_NAME",
                                        "Lim::ALSO_UNREAD", "MAX", "Vars", "Nothing" };
  printf("read:");
  for (size_t i = 0; i < sizeof consts / sizeof *consts; i++) if (sp_ext_const_read(consts[i])) printf(" %s", consts[i]);
  puts("");
  return 0;
}
