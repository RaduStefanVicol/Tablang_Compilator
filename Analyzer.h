#pragma once
#include <vector>
#include "SymTable.h"

class Analyzer {
    SymTable* table;                 
    vector<SymTable*> tables;        
    int errorCount = 0;
    void error(const string& msg);
public:
    Analyzer(SymTable* global) : table(global) { tables.push_back(global); }
    ~Analyzer() { for (size_t i = 1; i < tables.size(); i++) delete tables[i]; } 
    int errors() const { return errorCount; }

    void enterScope(const string& name);
    void exitScope();
    void printTables();

    void declareVar(const string& type, const string& name);
    void declareFunc(const string& type, const string& name, ParamList* params);

};
