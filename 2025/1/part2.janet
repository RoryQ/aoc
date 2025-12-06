#!/usr/bin/env janet

(defn splitlines
  [s]
  (string/split "\n" s))

(defn readlines
  [filename]
  (splitlines (slurp filename)))

(defn parse-vector
  [line]
  (let [direction (keyword (string/slice line 0 1))
        magnitude (scan-number (string/slice line 1))]
    [direction magnitude]))

(defn move
  [step vector]
  (let [[direction magnitude] vector
        [position _] step
        delta (case direction
                :L (* -1 magnitude)
                :R (* 1 magnitude)
                position)
        raw-pos (+ position delta)
        new-pos (mod raw-pos 100)

        start (if (pos? delta) position (dec position))
        end (if (pos? delta) raw-pos (dec raw-pos))
        turns (- (div end 100) (div start 100))]
    [new-pos turns]))

(defn main
  [& args]
  (let [vectors (map parse-vector (readlines (get args 1)))
        positions (accumulate move [50 0] vectors)]
    (pp positions)
    (print (sum (map (fn [[_ turns]] (math/abs turns)) positions)))))
