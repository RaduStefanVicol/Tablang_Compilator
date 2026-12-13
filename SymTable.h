#pragma once
#include <iostream>
#include <map>
#include <string>
#include <vector>
#include "Value.h"

using namespace std;

// Un parametru al unei functii
class Param {
public:
    string type;
    string name;
    Param(const string& t, const string& n) : type(t), name(n) {}
};

class ParamList {
public:
    vector<Param> params;
    void add(const string& type, const string& name) { params.push_back(Param(type, name)); }
};

class Symbol {
public:
    string    name;
    string    type;     // var: tipul variabilei; func: tipul returnat
    string    kind;     // "var" sau "func"

    Value     value;    // var: valoarea curenta (setata la asignare)
    ParamList params;   // func: parametrii

    Symbol() {}
    Symbol(const string& n, const string& t, const string& k)
        : name(n), type(t), kind(k) {}
};

class SymTable {
    string name;
    map<string, Symbol> ids;
public:
    SymTable* parent;                             // scope-ul care il contine (nullptr pentru global)

    SymTable(const string& name, SymTable* parent = nullptr) : name(name), parent(parent) {}
    const string& getName() const { return name; }
    bool existsId(const string& id) const { return ids.count(id) > 0; }   // doar in acest scope
    Symbol* getSymbol(const string& id);          // doar in acest scope; nullptr daca nu exista
    void addVar(const string& type, const string& id);
    void addFunc(const string& type, const string& id, const ParamList& params);
    void printVars();
    ~SymTable();
};
