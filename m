<!DOCTYPE html>
<html lang="zh">
<head>
<meta charset="UTF-8">
<title>数字桩词汇生成器</title>
<style>
body {
  font-family: sans-serif;
  padding: 40px;
  background: #f5f7fa;
}
h1 {
  margin-bottom: 10px;
}
input {
  padding: 10px;
  font-size: 18px;
  width: 200px;
}
button {
  padding: 10px 16px;
  margin-left: 10px;
  font-size: 16px;
  cursor: pointer;
}
.section {
  margin-top: 30px;
}
.card {
  display: inline-block;
  padding: 10px 14px;
  margin: 6px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}
.tag {
  font-size: 12px;
  color: #666;
}
</style>
</head>

<body>

<h1>数字桩词汇生成器</h1>

<input id="numberInput" placeholder="输入数字，例如 12">
<button onclick="generate()">生成</button>

<div class="section">
  <h3>物品词</h3>
  <div id="objectList"></div>
</div>

<div class="section">
  <h3>场景词</h3>
  <div id="sceneList"></div>
</div>

<script>
// ===== 1. 数字映射 =====
const mapping = {
  "0": ["d","c","o"],
  "1": ["y","a","u"],
  "2": ["e","z","t"],
  "3": ["s","h","n"],
  "4": ["x","k","i"],
  "5": ["w","m","v"],
  "6": ["l","p"],
  "7": ["q","r"],
  "8": ["b","f"],
  "9": ["j","g"]
};

// ===== 2. 词库（可扩展🔥）=====
const wordDict = {
  "yz": [
    {word:"宇宙", type:"scene"},
    {word:"邮筒", type:"object"}
  ],
  "ye": [
    {word:"夜晚", type:"scene"},
    {word:"椰子", type:"object"}
  ],
  "yt": [
    {word:"阳台", type:"scene"},
    {word:"油条", type:"object"}
  ],
  "mz": [
    {word:"帽子", type:"object"}
  ],
  "ys": [
    {word:"医生", type:"scene"}
  ],
  "yl": [
    {word:"游乐场", type:"scene"}
  ],
  "bj": [
    {word:"杯子", type:"object"}
  ],
  "sg": [
    {word:"书柜", type:"object"}
  ]
};

// ===== 3. 生成组合 =====
function generateCombos(number) {
  let result = [''];

  for (let digit of number) {
    let letters = mapping[digit];
    let temp = [];

    for (let prefix of result) {
      for (let l of letters) {
        temp.push(prefix + l);
      }
    }

    result = temp;
  }

  return result;
}

// ===== 4. 主逻辑 =====
function generate() {
  const number = document.getElementById("numberInput").value;

  const combos = generateCombos(number);

  let objects = [];
  let scenes = [];

  combos.forEach(c => {
    if (wordDict[c]) {
      wordDict[c].forEach(item => {
        if (item.type === "object") objects.push(item.word);
        if (item.type === "scene") scenes.push(item.word);
      });
    }
  });

  render("objectList", objects);
  render("sceneList", scenes);
}

// ===== 5. 渲染 =====
function render(id, list) {
  const container = document.getElementById(id);
  container.innerHTML = "";

  if (list.length === 0) {
    container.innerHTML = "<p>无匹配</p>";
    return;
  }

  list.forEach(w => {
    const div = document.createElement("div");
    div.className = "card";
    div.innerText = w;
    container.appendChild(div);
  });
}

</script>

</body>
</html>
