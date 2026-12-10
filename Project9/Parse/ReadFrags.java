package Parse;
import java.io.IOException;
import java.io.Reader;
import java.util.HashMap;
import java.util.LinkedList;
import Symbol.Symbol;
import Temp.Label;
import Temp.Temp;

public class ReadFrags {
    private String s;
    private int p = 0;
    private Frame.Frame root;
    private HashMap<String, Temp> temps = new HashMap<String, Temp>();
    private HashMap<String, Label> labels = new HashMap<String, Label>();

    public ReadFrags(String text, Frame.Frame root){
        this.s = text;
        this.root = root;
    }

    public ReadFrags(Reader r, Frame.Frame root) throws IOException {
        StringBuilder sb = new StringBuilder();
        char[] buf = new char[4096];
        int n = r.read(buf);
        while (n > 0){
            sb.append(buf, 0, n);
            n = r.read(buf);
        }
        this.s = sb.toString();
        this.root = root;
    }

    private void skip(){
        while (p < s.length() && Character.isWhitespace(s.charAt(p))){
            p++;
        }
    }

    private String peek(){
        skip();
        if (p >= s.length()){
            return null;
        }
        char c = s.charAt(p);
        if (c == '(' || c == ')'){
            return String.valueOf(c);
        }
        int q = p;
        while (q < s.length()){
            char d = s.charAt(q);
            if (Character.isWhitespace(d) || d == '(' || d == ')'){
                break;
            }
            q++;
        }
        return s.substring(p, q);
    }

    private String next() throws ParseException {
        String t = peek();
        if (t == null){
            throw new ParseException("Unexpected end of input");
        }
        p += t.length();
        return t;
    }

    private void expect(String x) throws ParseException {
        String t = next();
        if (!t.equals(x)){
            throw new ParseException("Encountered \"" + t + "\" but was expecting \"" + x + "\"");
        }
    }

    private Temp temp(String name) throws ParseException {
        if (!name.matches("t[0-9]+")){
            throw new ParseException("Encountered \"" + name + "\" but was expecting a temp");
        }
        Temp r = Riscv.RiscvFrame.register(name);
        if (r != null){
            return r;
        }
        Temp t = temps.get(name);
        if (t == null){
            t = new Temp();
            temps.put(name, t);
        }
        return t;
    }

    private Label label(String name){
        Label l = labels.get(name);
        if (l == null){
            if (name.matches("L[0-9]+")){
                l = new Label();
            } else {
                l = new Label(name);
            }
            labels.put(name, l);
        }
        return l;
    }

    private int relop(String name) throws ParseException {
        if (name.equals("EQ")) return Tree.CJUMP.EQ;
        if (name.equals("NE")) return Tree.CJUMP.NE;
        if (name.equals("LT")) return Tree.CJUMP.LT;
        if (name.equals("GT")) return Tree.CJUMP.GT;
        if (name.equals("LE")) return Tree.CJUMP.LE;
        if (name.equals("GE")) return Tree.CJUMP.GE;
        if (name.equals("ULT")) return Tree.CJUMP.ULT;
        if (name.equals("ULE")) return Tree.CJUMP.ULE;
        if (name.equals("UGT")) return Tree.CJUMP.UGT;
        if (name.equals("UGE")) return Tree.CJUMP.UGE;
        throw new ParseException("Encountered \"" + name + "\" but was expecting a relop");
    }

    private int binop(String name) throws ParseException {
        if (name.equals("PLUS")) return Tree.BINOP.PLUS;
        if (name.equals("MINUS")) return Tree.BINOP.MINUS;
        if (name.equals("MUL")) return Tree.BINOP.MUL;
        if (name.equals("DIV")) return Tree.BINOP.DIV;
        if (name.equals("AND")) return Tree.BINOP.AND;
        if (name.equals("OR")) return Tree.BINOP.OR;
        if (name.equals("LSHIFT")) return Tree.BINOP.LSHIFT;
        if (name.equals("RSHIFT")) return Tree.BINOP.RSHIFT;
        if (name.equals("ARSHIFT")) return Tree.BINOP.ARSHIFT;
        if (name.equals("BITAND")) return Tree.BINOP.BITAND;
        if (name.equals("BITOR")) return Tree.BINOP.BITOR;
        if (name.equals("BITXOR")) return Tree.BINOP.BITXOR;
        throw new ParseException("Encountered \"" + name + "\" but was expecting a binop");
    }

    private Frame.Access access() throws ParseException {
        String kind = next();
        expect("(");
        String v = next();
        expect(")");
        if (kind.equals("InReg")){
            return new Riscv.InReg(temp(v));
        }
        if (kind.equals("InFrame")){
            return new Riscv.InFrame(Integer.parseInt(v));
        }
        throw new ParseException("Encountered \"" + kind + "\" but was expecting an access");
    }

    private Frame.Frame frame() throws ParseException {
        String header = next();
        if (!header.endsWith("Frame")){
            throw new ParseException("Encountered \"" + header + "\" but was expecting a frame");
        }
        expect("(");
        String name = next();
        if (name.endsWith(":")){
            name = name.substring(0, name.length() - 1);
        }
        Frame.Frame f = root.newFrame(Symbol.symbol(name));
        expect("Formals");
        expect("(");
        while (!peek().equals(")")){
            f.formals.add(access());
        }
        expect(")");
        expect("Actuals");
        expect("(");
        while (!peek().equals(")")){
            f.actuals.add(access());
        }
        expect(")");
        expect("BadPtr");
        expect("(");
        next();
        expect(")");
        expect("BadSub");
        expect("(");
        next();
        expect(")");
        while (!peek().equals(")")){
            next();
            expect("(");
            next();
            expect(")");
        }
        expect(")");
        return f;
    }

    private Tree.Stm stm() throws ParseException {
        String kind = next();
        expect("(");
        Tree.Stm r;
        if (kind.equals("SEQ")){
            Tree.Stm left = stm();
            Tree.Stm right = stm();
            r = new Tree.SEQ(left, right);
        } else if (kind.equals("LABEL")){
            r = new Tree.LABEL(label(next()));
        } else if (kind.equals("JUMP")){
            Tree.Exp e = exp();
            if (e instanceof Tree.NAME){
                r = new Tree.JUMP(((Tree.NAME) e).label);
            } else {
                r = new Tree.JUMP(e, new LinkedList<Label>());
            }
        } else if (kind.equals("CJUMP")){
            int op = relop(next());
            Tree.Exp left = exp();
            Tree.Exp right = exp();
            Label t = label(next());
            Label f = label(next());
            r = new Tree.CJUMP(op, left, right, t, f);
        } else if (kind.equals("MOVE")){
            Tree.Exp dst = exp();
            Tree.Exp src = exp();
            r = new Tree.MOVE(dst, src);
        } else if (kind.equals("EXP")){
            r = new Tree.EXP(exp());
        } else {
            throw new ParseException("Encountered \"" + kind + "\" but was expecting a statement");
        }
        expect(")");
        return r;
    }

    private Tree.Exp exp() throws ParseException {
        String kind = next();
        expect("(");
        Tree.Exp r;
        if (kind.equals("CONST")){
            r = new Tree.CONST(Integer.parseInt(next()));
        } else if (kind.equals("NAME")){
            r = new Tree.NAME(label(next()));
        } else if (kind.equals("TEMP")){
            r = new Tree.TEMP(temp(next()));
        } else if (kind.equals("BINOP")){
            int op = binop(next());
            Tree.Exp left = exp();
            Tree.Exp right = exp();
            r = new Tree.BINOP(op, left, right);
        } else if (kind.equals("MEM")){
            r = new Tree.MEM(exp());
        } else if (kind.equals("CALL")){
            Tree.Exp func = exp();
            LinkedList<Tree.Exp> args = new LinkedList<Tree.Exp>();
            while (!peek().equals(")")){
                args.add(exp());
            }
            r = new Tree.CALL(func, args);
        } else if (kind.equals("ESEQ")){
            Tree.Stm stm = stm();
            Tree.Exp e = exp();
            r = new Tree.ESEQ(stm, e);
        } else {
            throw new ParseException("Encountered \"" + kind + "\" but was expecting an expression");
        }
        expect(")");
        return r;
    }

    public LinkedList<Translate.Frag> Program() throws ParseException {
        Temp.reset(32);
        Label.reset();
        LinkedList<Translate.Frag> frags = new LinkedList<Translate.Frag>();
        String t = peek();
        while (t != null){
            next();
            if (t.equals("DataFrag")){
                expect("(");
                if (p < s.length() && s.charAt(p) == '\r'){
                    p++;
                }
                if (p < s.length() && s.charAt(p) == '\n'){
                    p++;
                }
                int end = s.indexOf("\n)", p);
                if (end < 0){
                    throw new ParseException("Unterminated DataFrag");
                }
                frags.add(new Translate.DataFrag(s.substring(p, end)));
                p = end + 2;
            } else if (t.equals("ProcFrag")){
                expect("(");
                Frame.Frame f = frame();
                Tree.Stm body = null;
                if (!peek().equals(")")){
                    body = stm();
                }
                expect(")");
                frags.add(new Translate.ProcFrag(body, f));
            } else {
                throw new ParseException("Encountered \"" + t + "\" but was expecting DataFrag or ProcFrag");
            }
            t = peek();
        }
        return frags;
    }
}