# Pure-Janet JetBrains-style language intelligence for clojure.

(def- clojure-keywords ["def" "defn" "defn-" "defmacro" "defprotocol" "defrecord" "deftype" "ns" "let" "fn" "if" "when" "cond" "case" "loop" "recur" "do" "try" "catch" "finally" "throw" "true" "false" "nil"])
(def- clojure-stdlib ["map" "filter" "reduce" "assoc" "dissoc" "get" "get-in" "update" "conj" "into" "println" "str" "atom" "swap!" "deref"])
(def- clojure-symbol-rules [["(defn " "function"] ["(defn- " "function"] ["(defmacro " "function"] ["(def " "variable"] ["(defprotocol " "interface"] ["(defrecord " "struct"] ["(ns " "module"]])
(def- clojure-import-prefixes ["(:require " "(require "])

(lang-intel/define "clojure"
  {:keywords clojure-keywords
    :completions (janet-intel/context-completions "clojure" clojure-stdlib)
    :formatter (fn [text &] (janet-format/sexp text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "clojure" buf path text clojure-symbol-rules clojure-import-prefixes))
    :hover (janet-intel/hover-with-ast "clojure")
    :inspections [(janet-intel/todo-inspection "clojure")
                  (janet-intel/trailing-ws-inspection "clojure")]
    :intentions [(janet-intel/flip-eq-intention "clojure")
                 (janet-intel/doc-comment-intention "clojure" ";;")]})
