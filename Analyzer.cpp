#include "Analyzer.h"

extern int yylineno;

void Analyzer::error(const string& msg) {
    cout << "error at line " << yylineno << ": " << msg << endl;
    errorCount++;
}

void Analyzer::enterScope(const string& name) {
    cout << "[line " << yylineno << "] enter scope " << name << endl;
    table = new SymTable(name, table);   // noul scope are ca parinte scope-ul curent
    tables.push_back(table); //La Tablang s-ar putea sa ajute sa returnam pointer la tabel
    //Ca sa stim la ce tabel suntem
}

void Analyzer::exitScope() {
    cout << "[line " << yylineno << "] exit scope " << table->getName() << endl;
    table = table->parent;               // tabela ramane in `tables`, pentru afisare
}

void Analyzer::printTables() {
    for (SymTable* t : tables) t->printVars();
}

void Analyzer::declareVar(const string& type, const string& name) {
    if (table->existsId(name)) {
        error("'" + name + "' is already defined");
        return;
    }
    table->addVar(type, name);
}

void Analyzer::declareFunc(const string& type, const string& name, ParamList* params) {
    if (table->existsId(name))
        error("'" + name + "' is already defined");
    else
        table->addFunc(type, name, *params);
    delete params;
}





