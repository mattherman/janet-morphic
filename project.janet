(declare-project
  :name "janet-morphic"
  :description ```A Morphic UI framework in Janet ```
  :author ```Matthew Herman ```
  :dependencies @["spork" "jaylib"]
  :version "0.0.0")

(declare-executable
  :name "janet-morphic"
  :entry "janet-morphic/init.janet")
