#!/usr/bin/env janet

(defn read-input
    [filename]
    (slurp filename))

# 50
# L68
# L30
# R48
# L5
# R60
# L55
# L1
# L99
# R14
# L82

(defn splitlines
  [s]
  (string/split "\n" s))

(defn readlines
    [filename]
    (splitlines (read-input filename)))

(defn parse-vector
    [line]
    (let [direction (keyword (string/slice line 0 1))
          magnitude (scan-number (string/slice line 1))]
      [direction magnitude])
)

(defn move
    [position vector]
    (let [[direction magnitude] vector
          raw-position (case direction
                    :L (- position magnitude)
                    :R (+ position magnitude)
                    position)]
      (mod raw-position 100))
)


(defn main
  [& args]
  (let [vectors (map parse-vector (readlines (get args 1)))
        positions (accumulate move 50 vectors)]
    (pp positions)
    (print (length
            (filter (fn [x] (= x 0)) positions))))
)
