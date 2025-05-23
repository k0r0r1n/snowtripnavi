class GunmaSkiDiagnosisController < ApplicationController
  def index
    @questions = [
      {
        number: 1,
        content: "スキー・スノボの経験は？",
        name: :experience,
        choices: ["初めて", "少し経験あり", "中級以上"]
      },
      {
        number: 2,
        content: "行くとしたら何人で？",
        name: :people,
        choices: ["ひとり", "友達と", "家族と"]
      },
      {
        number: 3,
        content: "移動手段は？",
        name: :transport,
        choices: ["車", "電車・バス", "送迎付き宿"]
      },
      {
        number: 4,
        content: "滞在スタイルは？",
        name: :stay,
        choices: ["日帰り", "1泊", "2泊以上"]
      },
      {
        number: 5,
        content: "どんな雰囲気を求める？",
        name: :atmosphere,
        choices: ["にぎやか", "静か", "自然重視"]
      }
    ]
  end

  def result
  @selected_answers = params.permit(:experience, :people, :transport, :stay, :atmosphere)
    @result = diagnose_ski_resort(@selected_answers)
    render :result # result.html.erbを表示するように修正
  end

  private

  def diagnosis_params
    params.permit(:experience, :people, :transport, :stay, :atmosphere) # 許可するパラメータを指定
  end

  def diagnose_ski_resort(answers)
    scores = { "万座温泉スキー場" => 0, "川場スキー場" => 0, "草津国際スキー場" => 0 }

    scores["万座温泉スキー場"] += 1 if answers[:experience] == "初めて"
    scores["万座温泉スキー場"] += 1 if answers[:atmosphere] == "静か"
    scores["万座温泉スキー場"] += 1 if answers[:stay] == "1泊"
    scores["万座温泉スキー場"] += 1 if answers[:people] == "家族と"
    scores["万座温泉スキー場"] += 1 if answers[:transport] == "送迎付き宿"

    scores["川場スキー場"] += 1 if answers[:experience] == "中級以上"
    scores["川場スキー場"] += 1 if answers[:atmosphere] == "にぎやか"
    scores["川場スキー場"] += 1 if answers[:stay] == "日帰り"
    scores["川場スキー場"] += 1 if answers[:transport] == "車"
    scores["川場スキー場"] += 1 if answers[:people] == "友達と"

    scores["草津国際スキー場"] += 1 if answers[:transport] == "電車・バス"
    scores["草津国際スキー場"] += 1 if answers[:stay] == "日帰り"
    scores["草津国際スキー場"] += 1 if answers[:atmosphere] == "自然重視"
    scores["草津国際スキー場"] += 1 if answers[:experience] == "少し経験あり"
    scores["草津国際スキー場"] += 1 if answers[:stay] == "2泊以上"

    recommended_ski_resort = scores.max_by { |_name, score| score }.first

    case recommended_ski_resort
    when "万座温泉スキー場"
      { name: "万座温泉スキー場", message: "雪と静けさを楽しむ、大人のスノートリップ！", image: "manza.jpg", url: "#" }
    when "川場スキー場"
      { name: "川場スキー場", message: "首都圏から日帰りOK！アクティブ派におすすめ！", image: "kawaba.jpg", url: "#" }
    else # "草津国際スキー場"
      { name: "草津国際スキー場", message: "温泉もゲレンデも満喫できる、バランス派に！", image: "kusatsu.jpg", url: "#" }
    end
  end
end

class GunmaSkiDiagnosisController < ApplicationController
  def ranking
    @rankings = [
      { rank: 1, name: "川場スキー場", comment: "日帰りでもアクセス良好！パークも楽しい", image: "kawaba.jpg" },
      { rank: 2, name: "草津国際スキー場", comment: "温泉もゲレンデも満喫できるバランス型", image: "kusatsu.jpg" },
      { rank: 3, name: "万座温泉スキー場", comment: "静かで雪質最高、ゆったり派におすすめ", image: "manza.jpg" }
    ]
  end
end

def beginner
end
