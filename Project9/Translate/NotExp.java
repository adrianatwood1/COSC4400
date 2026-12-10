/* Copyright (C) 1997-2003, Purdue Research Foundation of Purdue University.
 * All rights reserved.  */
package Translate;
import Temp.Label;

/**
 * Boolean not: as a value it flips the low bit, as a condition it
 * swaps the true and false labels.
 */

public class NotExp extends Exp {
    Exp exp;

    NotExp(Exp e) {
	exp = e;
    }

    Tree.Exp unEx() {
	return new Tree.BINOP(Tree.BINOP.BITXOR, exp.unEx(), new Tree.CONST(1));
    }

    Tree.Stm unNx() {
	return new Tree.EXP(unEx());
    }

    Tree.Stm unCx(Label t, Label f) {
	return exp.unCx(f, t);
    }
}