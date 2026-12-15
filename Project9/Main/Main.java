/**
 * COSC 4400 - Final Project
 * Full MiniJava compiler. Reads a MiniJava program from standard input
 * (or a file named on the command line) and prints RISC-V assembly
 * Phases: parse, type check, translate, canonicalize, instruction
 * selection, register allocation, then print.
 * @authors adrian atwood pj panarese
 * Instructor Dr.Brylow
 * TA-BOT:MAILTO adrian.atwood-langeler@marquette.edu patrick.panarese@marquette.edu
 */
package Main;

import java.io.PrintWriter;
import java.util.LinkedList;
import java.util.List;

public class Main {
    public static void main(String[] args){
        java.io.Reader reader;
        try {
            if (args.length > 0 && !args[0].equals("-")){
                reader = new java.io.FileReader(args[0]);
            } else {
                reader = new java.io.InputStreamReader(System.in);
            }

            // parse
            Absyn.Program ast = new Parse.MiniJavaParser(reader).Goal();

            // type check
            Types.GlobalSymbolTable global = new Types.GlobalSymbolTable();
            ast.accept(new Semant.BuildSymbolVisitor(global));
            for (String className : global.classes.keySet()){
                global.getClass(className).assembleInheritance(global);
            }
            Semant.Main.hasError = false;
            ast.accept(new Semant.TypeCheckVisitor(global));
            if (Semant.Main.hasError){
                System.exit(1);
            }

            // translate to IR trees
            Translate.Translate translate =
                new Translate.Translate(new Riscv.RiscvFrame(), global);
            ast.accept(translate);

            PrintWriter writer = new PrintWriter(System.out);
            writer.println("#include <riscv.h>");

            // data section first: vtables and strings
            for (Translate.Frag frag : translate.results()){
                if (frag instanceof Translate.DataFrag){
                    if (frag.toString().contains("__main")) continue;
                    writer.println(frag);
                }
            }

            // then each method
            for (Translate.Frag frag : translate.results()){
                if (frag instanceof Translate.ProcFrag){
                    Translate.ProcFrag p = (Translate.ProcFrag) frag;
                    Riscv.RiscvFrame frame = (Riscv.RiscvFrame) p.frame;

                    // canonical trees, basic blocks, traces
                    List<Tree.Stm> traced = new LinkedList<Tree.Stm>();
                    if (p.body != null){
                        LinkedList<Tree.Stm> stms = Canon.Canon.linearize(p.body);
                        Canon.BasicBlocks blocks = new Canon.BasicBlocks(stms);
                        new Canon.TraceSchedule(blocks, traced);
                    }

                    // instruction selection
                    frame.procEntryExit1(traced);
                    List<Assem.Instr> code = frame.codeGen(traced);

                    // register allocation and printing
                    new Riscv.SpillAlloc(frame, code, writer).run();
                }
            }
            writer.flush();
        }
        catch (java.io.FileNotFoundException e){
            System.err.println("File Not Found: " + args[0]);
            System.exit(1);
        }
        catch (Parse.ParseException e){
            System.err.println("Parse Error: " + e.getMessage());
            System.exit(1);
        }
        catch (Parse.TokenMgrError e){
            System.err.println("Lexical Error: " + e.getMessage());
            System.exit(1);
        }
    }
}