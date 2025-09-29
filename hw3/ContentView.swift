import SwiftUI

// MARK: - App 入口（含底部分頁骨架）
struct ContentView: View {
    var body: some View {
        TabView {
            Text("專屬資訊")
                .tabItem { Image(systemName: "doc.text"); Text("專屬資訊") }

            ProductsView()
                .tabItem { Image(systemName: "iphone"); Text("產品") }

            Text("深入探索")
                .tabItem { Image(systemName: "safari"); Text("探索") }

            Text("搜尋")
                .tabItem { Image(systemName: "magnifyingglass"); Text("搜尋") }

            Text("購物袋")
                .tabItem { Image(systemName: "bag"); Text("購物袋") }
        }
    }
}

// MARK: - 完整「產品」頁
struct ProductsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // ========== 產品 ==========

                VStack(alignment: .leading, spacing: 24) {
                    SectionHeaderWithAvatar(title: "產品", avatar: "myAvatar")
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ProductCard(image: "iphone", title: "iPhone")
                            ProductCard(image: "applewatch", title: "Apple Watch")
                            ProductCard(image: "ipad", title: "iPad")
                            ProductCard(image: "mac", title: "Mac")
                            ProductCard(image: "visionpro", title: "Apple Vision Pro")
                        }
                        .padding(.horizontal)
                    }
                }


                // ========== 配件 ==========
                SectionTitle("配件")

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        CapsuleTag("所有配件")
                        CapsuleTag("MagSafe")
                        CapsuleTag("錶帶")
                        CapsuleTag("家庭")
                        CapsuleTag("充電")
                        CapsuleTag("保護配件與防護")
                        CapsuleTag("音訊")
                        CapsuleTag("Beats")
                    }
                    .padding(.horizontal)
                }

                // ========== 最新消息（大 Banner） ==========
                SectionTitle("最新消息")

                // ========== iPhone 17 Pro ==========
                ProPromoCard(
                    image: "banner_pro",
                    badge: "全新",
                    title: "iPhone 17 Pro",
                    subtitle: "Pro 實力全釋放。",
                    priceLine: "NT$39,900 起；換購另享折抵優惠**"
                )


                // ========== iPhone Air ==========
                BigPromoCard_air(
                    image: "air_side",
                    badge: "全新",
                    title: "iPhone Air",
                    subtitle: "迄今最薄 iPhone，前所未有。",
                    priceLine: "NT$36,900 起；換購另享折抵優惠**"
                )

                // ========== iPhone / Watch 橫向卡片（去掉 GeometryReader） ==========
                let cardWidth = UIScreen.main.bounds.width * 0.95

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 0) {
                        BigPromoCard(
                            image: "iphone17_fans",
                            badge: "全新",
                            title: "iPhone 17",
                            subtitle: "神妙神彩",
                            priceLine: "NT$29,900 起；換購另享折抵優惠**"
                        )
                        .frame(width: cardWidth)

                        BigPromoCard(
                            image: "watch_series11",
                            badge: "全新",
                            title: "Apple Watch Series 11",
                            subtitle: "更強大，更貼近你。",
                            priceLine: "NT$12,900 起"
                        )
                        .frame(width: cardWidth)

                        BigPromoCard(
                            image: "watch_se3",
                            badge: "全新",
                            title: "Apple Watch SE",
                            subtitle: "基本功能，剛剛好。",
                            priceLine: "NT$7,900 起"
                        )
                        .frame(width: cardWidth)
                        
                        ProPromoCard(
                            image: "watch_ultra3",
                            badge: "全新",
                            title: "Apple Watch Ultra 3",
                            subtitle: "飆出你的野。",
                            priceLine: "NT$26,900 起"
                        )
                        .frame(width: cardWidth)
                        
                        BigPromoCard(
                            image: "airpods3",
                            badge: "全新",
                            title: "AirPods Pro 3",
                            subtitle: "現具備世上最強入耳主動式降噪‘‘，全新心率感測功能‘，還有最長可達8小時的電池續航力‘‘。",
                            priceLine: "NT$7,400"
                        )
                        .frame(width: cardWidth)
                    }
                    .padding(.horizontal,5) // 讓左右兩邊近一點
                }
                .frame(height: 520) // 可保留，控制卡片列高度



                // ========== 精選（水平卡片） ==========
                SectionTitle("精選")
                let cardWidth_2 = UIScreen.main.bounds.width * 0.8
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        FeatureCard(
                            image: "bts",
                            topText: "優惠於 9 月 30 日截止",
                            title: "買 Mac 或 iPad 優惠組合\n上大專省多多。",
                            caption: "還有最後機會可搭配 AirPods 或指定配件。請至 apple.com/tw 進一步了解"
                        )
                        .frame(width: cardWidth_2)
                        
                        FeatureCard(
                            image: "ai",
                            topText: "",
                            title: "Apple Intelligence",
                            caption: "助你撰寫文句、表達自我，輕鬆完成各種任務。請至 apple.com/tw 進一步了解。"
                        )
                        .frame(width: cardWidth_2)

                    }
                    .padding(.horizontal)
                }

                // ========== 省錢妙招（Trade In） ==========
                SectionTitle("省錢妙招")
                TradeInCard()

                // ========== Apple Store 就是不同（純文字卡片＋圓點指示器） ==========
                SectionTitle("Apple Store 就是不同")

                let cardW = UIScreen.main.bounds.width * 0.9

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        StoreDifferentCard(
                            title: "",
                            subtitle: "可享免額外付費的運送服務，或是前往 Apple 直營店輕鬆取貨。",
                            iconImage: "truck_green",
                            ctaText: "進一步了解 >",
                            activeIndex: 0, totalDots: 4,
                            cardWidth: cardW, cardBG: Color(white: 0.96)
                        )

                        // 你可以複製更多張（不同內容 / activeIndex 改 1,2,3）
                        StoreDifferentCard(
                            title: "",
                            subtitle: "由你訂製，專屬於你。表情符號、名字與數字可混搭鐫刻，免額外付費。",
                            iconImage: "smile",
                            ctaText: "進一步了解 >",
                            activeIndex: 1, totalDots: 4,
                            cardWidth: cardW, cardBG: Color(white: 0.96)
                        )

                        
                        StoreDifferentCard(
                            title: "",
                            subtitle: "自訂你的Mac 並打造專屬的Apple Watch 錶款。",
                            iconImage: "pc",
                            ctaText: "進一步了解 >",
                            activeIndex: 1, totalDots: 4,
                            cardWidth: cardW, cardBG: Color(white: 0.96)
                        )
                    }
                    .padding(.horizontal, 20)  // 左右縮進
                }


                // ========== 為你的裝置選購（水平捲動商品卡） ==========
                SectionTitle("為你的裝置選購")
                
                DeviceMainCard(
                    image: "iphone15pro",
                    title: "大霸尖山",
                    subtitle: "iPhone 15 Pro"
                )
                
                // ========== 為你的裝置選購（2x2 Grid） ==========
                AccessoriesGridView()


                // 查看全部（置中膠囊）
                HStack {
                    Spacer()
                    Text("查看全部")
                        .font(.headline).bold()
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(Color.black)
                        .foregroundColor(.white)
                        .cornerRadius(22)
                    Spacer()
                }

                // ========== 盡享 Apple 精彩體驗（再一組水平卡片） ==========
                SectionTitle("盡享 Apple 精彩體驗")
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        FeatureCard_gray(
                            image: "free",
                            topText: "",
                            title: "免費試用 Apple Music 3 個月",
                            caption: "購買特定 Apple 裝置即可獲享"
                        )

                        FeatureCard_white(
                            image: "show",
                            topText: "APPLE TV+",
                            title: "購買 Apple 裝置，即可獲享3個月 Apple TV+免費訂閱服務",
                            caption: ""
                        )

                        FeatureCard_gray(
                            image: "home",
                            topText: "",
                            title: "開始使用智慧家庭配件",
                            caption: "探索你的居家能實現的所有精彩。"
                        )

                    }
                    .padding(.horizontal)
                }

                // ========== 需要協助選購嗎 ==========
                HelpSelectCard()

                // ========== 前往 Apple 直營店（水平卡） ==========
                SectionTitle("前往 Apple 直營店")
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        StoreCard(image: "101", title: "台北 101",
                                  desc: "4.8 公里 | 13 分\n上午 11:00 – 下午 9:30")
                        StoreCard(image: "a13", title: "信義 A13",
                                  desc: "4.3 公里 | 12 分\n上午 11:00 – 下午 9:30")
                    }
                    .padding(.horizontal)
                }

                // ========== 尋找 Apple 直營店（行內連結風格） ==========
                HStack {
                    Text("尋找 Apple 直營店")
                        .font(.headline).bold()
                    Text(">")
                        .font(.headline).bold()
                    Spacer()
                }
                .padding(.horizontal)

                // 備註腳註
                Text("** 實際換購折抵視你折抵換購裝置的狀況、推出年份與機型而有所差異。並非所有裝置均符合折抵條件。")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
                    .padding(.bottom, 32)
            }
            .padding(.top, 8)
        }
        .background(Color(white: 0.96))
    }
}

// MARK: - 元件

struct SectionHeaderWithAvatar: View {
    let title: String
    let avatar: String   // 頭像圖片名稱

    var body: some View {
        HStack {
            // 左邊標題
            Text(title)
                .font(.title).bold()

            Spacer()

            // 右邊頭像
            Image(avatar)
                .resizable()
                .scaledToFill()
                .frame(width: 36, height: 36)
                .clipShape(Circle()) // 圓形頭像
        }
        .padding(.horizontal)
    }
}


struct SectionTitle: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        Text(text)
            .font(.title2).bold()
            .padding(.horizontal)
    }
}

struct ProductCard: View {
    let image: String
    let title: String
    var body: some View {
        VStack(spacing: 8) {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 92, height: 92)
            Text(title).font(.subheadline).bold()
        }
        .frame(width: 130, height: 160)
        .background(Color.white)
        .cornerRadius(18)
    }
}

struct CapsuleTag: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        Text(text)
            .font(.subheadline).bold()
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color.white)
            .cornerRadius(22)
    }
}

struct Banner: View {
    let image: String
    var body: some View {
        Image(image)
            .resizable()
            .scaledToFit()
            .cornerRadius(24)
            .padding(.horizontal)
    }
}

struct ProPromoCard: View {
    let image: String
    let badge: String
    let title: String
    let subtitle: String
    let priceLine: String

    // 顏色可調（需要客製配色時改這裡）
    var cardBG: Color = .black
    var titleColor: Color = .white
    var subTitleColor: Color = Color.white.opacity(0.65)
    var priceBG: Color = Color(white: 0.18)
    var priceColor: Color = Color.white.opacity(0.9)

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // 背景整張黑底
            cardBG

            // 上半部：商品圖
            VStack(spacing: 0) {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 30)
                // 給下方文字與灰條預留高度（讓排版和右圖一樣）
                Spacer(minLength: 180)
            }

            // 文字區（位於灰條上方）
            VStack(alignment: .leading, spacing: 8) {
                if !badge.isEmpty {
                    Text(badge)
                        .font(.system(size: 16, weight: .heavy))
                        .foregroundColor(titleColor)
                }
                Text(title)
                    .font(.system(size: 34, weight: .heavy))   // 接近官方字重
                    .foregroundColor(titleColor)

                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.title3).bold()
                        .foregroundColor(subTitleColor)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 88)   // 與下方灰條拉出間距

            // 底部灰色資訊條（價格 + 購買）
            VStack {
                Spacer()
                HStack {
                    Text(priceLine)
                        .font(.footnote)
                        .foregroundColor(priceColor)
                    Spacer()
                    Text("購買")
                        .font(.headline).bold()
                        .padding(.horizontal, 18)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .foregroundColor(.black)
                        .cornerRadius(20)
                }
                .padding(.horizontal, 22)
                .padding(.vertical, 14)
                .background(priceBG)
            }
        }
        // 讓整張卡片有圓角（同時讓上面的圖、灰條都被一起裁圓角）
        .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
        .frame(maxWidth: .infinity, minHeight: 520)
        .padding(.horizontal)
    }
}


struct BigPromoCard_air: View {
    let image: String
    let badge: String
    let title: String
    let subtitle: String
    let priceLine: String

    // 顏色可調（需要客製配色時改這裡）
    var cardBG: Color = .white
    var titleColor: Color = .black
    var subTitleColor: Color = Color.gray.opacity(0.8)   // 比較淡一點的灰字
    var priceBG: Color = Color(white: 0.95)              // 淺灰底
    var priceColor: Color = Color.black.opacity(0.8)     // 深灰黑字

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // 背景整張黑底
            cardBG

            // 上半部：商品圖
            VStack(spacing: 0) {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 0)
                    .padding(.top, 16)
                    .padding(.bottom, 30)
                // 給下方文字與灰條預留高度（讓排版和右圖一樣）
                Spacer(minLength: 180)
            }

            // 文字區（位於灰條上方）
            VStack(alignment: .leading, spacing: 8) {
                if !badge.isEmpty {
                    Text(badge)
                        .font(.system(size: 16, weight: .heavy))
                        .foregroundColor(titleColor)
                }
                Text(title)
                    .font(.system(size: 34, weight: .heavy))   // 接近官方字重
                    .foregroundColor(titleColor)

                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.title3).bold()
                        .foregroundColor(subTitleColor)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 88)   // 與下方灰條拉出間距

            // 底部灰色資訊條（價格 + 購買）
            VStack {
                Spacer()
                HStack {
                    Text(priceLine)
                        .font(.footnote)
                        .foregroundColor(priceColor)
                    Spacer()
                    Text("購買")
                        .font(.headline).bold()
                        .padding(.horizontal, 18)
                        .padding(.vertical, 10)
                        .background(Color.black)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                .padding(.horizontal, 5)
                .padding(.vertical, 14)
                .background(priceBG)
            }
        }
        // 讓整張卡片有圓角（同時讓上面的圖、灰條都被一起裁圓角）
        .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
        .frame(maxWidth: .infinity, minHeight: 520)
        .padding(.horizontal)
        .background(.ultraThinMaterial)
    }
}

struct BigPromoCard: View {
    let image: String
    let badge: String
    let title: String
    let subtitle: String
    let priceLine: String

    // 顏色可調（需要客製配色時改這裡）
    var cardBG: Color = .white
    var titleColor: Color = .black
    var subTitleColor: Color = Color.gray.opacity(0.8)   // 比較淡一點的灰字
    var priceBG: Color = Color(white: 0.95)              // 淺灰底
    var priceColor: Color = Color.black.opacity(0.8)     // 深灰黑字

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // 背景整張黑底
            cardBG

            // 上半部：商品圖
            VStack(spacing: 0) {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 12)
                    .padding(.top, 16)
                    .padding(.bottom, 30)
                // 給下方文字與灰條預留高度（讓排版和右圖一樣）
                Spacer(minLength: 180)
            }

            // 文字區（位於灰條上方）
            VStack(alignment: .leading, spacing: 8) {
                if !badge.isEmpty {
                    Text(badge)
                        .font(.system(size: 16, weight: .heavy))
                        .foregroundColor(titleColor)
                }
                Text(title)
                    .font(.system(size: 34, weight: .heavy))   // 接近官方字重
                    .foregroundColor(titleColor)

                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.title3).bold()
                        .foregroundColor(subTitleColor)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 88)   // 與下方灰條拉出間距

            // 底部灰色資訊條（價格 + 購買）
            VStack {
                Spacer()
                HStack {
                    Text(priceLine)
                        .font(.footnote)
                        .foregroundColor(priceColor)
                    Spacer()
                    Text("購買")
                        .font(.headline).bold()
                        .padding(.horizontal, 18)
                        .padding(.vertical, 10)
                        .background(Color.black)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                .padding(.horizontal, 5)
                .padding(.vertical, 14)
                .background(priceBG)
            }
        }
        // 讓整張卡片有圓角（同時讓上面的圖、灰條都被一起裁圓角）
        .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
        .frame(maxWidth: .infinity, minHeight: 520)
        .padding(.horizontal)
        .background(.ultraThinMaterial)
    }
}


struct FeatureCard: View {
    let image: String
    let topText: String      // 最上面的小字（可空字串）
    let title: String        // 主標題
    let caption: String      // 底部補充說明（可空字串）

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 圖片
            Image(image)
                .resizable()
                .scaledToFit()
                .cornerRadius(18)
                .frame(height: 220)

            // 文字區
            VStack(alignment: .leading, spacing: 6) {
                if !topText.isEmpty {
                    Text(topText)
                        .font(.footnote)
                        .foregroundColor(.black)
                }

                Text(title)
                    .font(.title3).bold()
                    .fixedSize(horizontal: false, vertical: true) // 自動換行

                if !caption.isEmpty {
                    Text(caption)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .frame(width: 300, height: 400)
        .padding(16)
        .background(Color.white)
        .cornerRadius(24)
    }
}

struct FeatureCard_white: View {
    let image: String
    let topText: String
    let title: String
    let caption: String

    var body: some View {
        VStack(spacing: 0) {
            // 圖片區（固定高度）
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(height: 220)
                .clipped()

            // 文字區（固定高度，灰底）
            VStack(alignment: .leading, spacing: 6) {
                if !topText.isEmpty {
                    Text(topText)
                        .font(.footnote)
                        .foregroundColor(.black)
                }

                Text(title)
                    .font(.title3).bold()
                    .fixedSize(horizontal: false, vertical: true)

                if !caption.isEmpty {
                    Text(caption)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer() // 多餘空間留白，確保固定高度
            }
            .padding(16)
            .frame(height: 180, alignment: .topLeading) // 🔒 固定文字區高度
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white)
        }
        .frame(width: 300, height: 400) // 🔒 整張卡片固定高度
        .cornerRadius(24)
        .background(.ultraThinMaterial)
    }
}

struct FeatureCard_gray: View {
    let image: String
    let topText: String
    let title: String
    let caption: String

    var body: some View {
        VStack(spacing: 0) {
            // 圖片區（固定高度）
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(height: 220)
                .clipped()

            // 文字區（固定高度，灰底）
            VStack(alignment: .leading, spacing: 6) {
                if !topText.isEmpty {
                    Text(topText)
                        .font(.footnote)
                        .foregroundColor(.black)
                }

                Text(title)
                    .font(.title3).bold()
                    .fixedSize(horizontal: false, vertical: true)

                if !caption.isEmpty {
                    Text(caption)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer() // 多餘空間留白，確保固定高度
            }
            .padding(16)
            .frame(height: 180, alignment: .topLeading) // 🔒 固定文字區高度
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(white: 0.9))
        }
        .frame(width: 300, height: 400) // 🔒 整張卡片固定高度
        .cornerRadius(24)
        .background(.ultraThinMaterial)
    }
}




struct TradeInCard: View {
    var body: some View {
        VStack(spacing: 0) {
            // 上半部圖片：貼齊邊緣，沒有任何 padding
            Image("tradein")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .clipped()

            // 下半部文字：白底，自行調整排版
            VStack(alignment: .leading, spacing: 4) {
                Text("Trade In")
                    .font(.title).bold()
                Text("以你現有的裝置換購新產品，獲享折抵優惠**")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.bottom, 48)
            }
            .padding(16)                 // ← 只有文字區有內距
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white)     // ← 只給下半部白底
        }
        .background(Color.white)         // 讓上下視覺連成一張卡（不會產生白邊，因為沒有 padding）
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .padding(.horizontal)            // ← 外圍留白放在最外層
        .background(.ultraThinMaterial)
    }
}


struct StoreDifferentCard: View {
    // 內容
    let title: String
    let subtitle: String
    let iconImage: String          // 用你的 Assets：例如 "truck_green"
    let ctaText: String            // 例如 "進一步了解 >"
    
    // 分頁點（這張卡是第幾個）
    let activeIndex: Int           // 0-based
    let totalDots: Int             // 總點數
    
    // 外觀
    var cardWidth: CGFloat = UIScreen.main.bounds.width * 0.9
    var cardBG: Color = Color(white: 0.96)

    var body: some View {
        VStack(spacing: 16) {
            // 大標（置左或置中都行；官方是置左，這裡示範置左的 section title 外，卡片內文置中）
            Text(title)
                .font(.system(size: 1))
                .frame(maxWidth: .infinity, alignment: .leading)

            // 置中區塊
            VStack(spacing: 16) {
                // 綠色卡車 icon 圖
                Image(iconImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 48)

                // 置中副標（多行）
                Text(subtitle)
                    .font(.title3).bold()
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)

                // CTA 膠囊
                Text(ctaText)
                    .font(.headline).bold()
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    //.background(Color.black)
                    .foregroundColor(.black)
                    .cornerRadius(22)

                // 分頁點（用文字圓點，符合課堂限制）
                HStack(spacing: 8) {
                    ForEach(0..<totalDots, id: \.self) { i in
                        Text("•")
                            .font(.title3)
                            .foregroundColor(i == activeIndex ? .black : .gray.opacity(0.5))
                    }
                }
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(16)
        .frame(width: cardWidth)
        .background(cardBG)
        .cornerRadius(18)
    }
}


// 主裝置卡（例如 iPhone 15 Pro）
struct DeviceMainCard: View {
    let image: String
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(spacing: 12) {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(height: 220)
            
            VStack(spacing: 4) {
                Text(title)
                    .font(.title2).bold()
                    .padding(.bottom, 5)
                Text(subtitle)
                    .font(.subheadline).bold()
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(Color(white: 0.96))
        .cornerRadius(24)
        .padding(.horizontal)
    }
}


struct AccessoryGridCard: View {
    let image: String
    let title: String
    let price: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            // 白底框（只放圖片）
            ZStack(alignment: .topTrailing) {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 120)  // 固定圖片大小
                    .cornerRadius(12)
                    .padding(5)         // 圖片內距，避免緊貼邊
            }
            .frame(width: 160, height: 160)   // 白色方框
            .background(Color.white)
            .cornerRadius(18)
            
            // 文字（在白框外面）
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline).bold()
                    .lineLimit(2)
                    .frame(height: 40, alignment: .topLeading) // 固定高度，兩行對齊
                Text(price)
                    .font(.subheadline).bold()
                    .foregroundColor(Color.black)
            }
            .frame(width: 160, alignment: .leading) // 跟白框寬度對齊
        }
    }
}


struct AccessoriesGridView: View {
    let accessories: [(String, String, String)] = [
        ("acc_belkin_power", "Belkin BoostCharge Pro 磁吸充電行動電源 10K + 連接線", "NT$3,690"),
        ("acc_airtag", "AirTag", "NT$990"),
        ("acc_satechi_stand", "Satechi 磁吸式卡套立架 (MagSafe 相容) - 黑色", "NT$1,490"),
        ("acc_belkin_stand", "Belkin BoostCharge Pro 三合一磁吸充電立架", "NT$4,590")
    ]
    
    // 兩欄固定寬度 Grid
    let columns = [
        GridItem(.fixed(160), spacing: 16),
        GridItem(.fixed(160), spacing: 16)
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(accessories, id: \.1) { item in
                AccessoryGridCard(image: item.0, title: item.1, price: item.2)
            }
        }
        .padding(.horizontal)
    }
}


struct AccessoryCard: View {
    let image: String
    let title: String
    let price: String
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack(alignment: .topTrailing) {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(18)
            }
            Text(title).font(.headline).bold()
            Text(price).font(.subheadline).foregroundColor(.secondary)
        }
        .frame(width: 300)
        .padding(12)
        .background(Color.white)
        .cornerRadius(22)
    }
}

struct HelpSelectCard: View {
    var body: some View {
        VStack(spacing: 20) {
            
            // 標題
            Text("需要協助選購嗎？")
                .font(.title2).bold()
                .padding(.horizontal)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            // 人像圖
            Image("help_team")
                .resizable()
                .scaledToFit()
                .frame(height: 140)   // 固定高度
                .cornerRadius(12)

            // 副標題
            Text("專員協助選購，怎麼方便怎麼來。")
                .font(.body).bold()
                .foregroundColor(Color.black)
                .multilineTextAlignment(.center)

            // 電話聯絡區塊
            VStack(spacing: 8) {
                Image("phone")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 75, height: 75)   // 控制 icon 大小
                    .foregroundColor(.blue)

                Text("透過電話聯絡我們")
                    .font(.subheadline).bold()
                    .multilineTextAlignment(.center)
            }
            .padding(.top, 8)
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(Color.white)
    }
}

struct StoreCard: View {
    let image: String
    let title: String
    let desc: String

    var body: some View {
        VStack(spacing: 0) {
            // 上半部圖片（固定高度）
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(height: 200) // ✅ 固定圖片高度
                .clipped()

            // 下半部文字區（固定高度 + 白底）
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.title2).bold()

                Text(desc)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Spacer() // ✅ 保持固定高度時文字靠上
            }
            .padding(16)
            .frame(height: 140, alignment: .topLeading) // ✅ 固定文字區高度
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white)
        }
        .frame(maxWidth: .infinity, minHeight: 340, maxHeight: 340) // ✅ 整張卡片固定高度
        .background(Color.white)
        .cornerRadius(24)
        .padding(.horizontal)
    }
}

// 預覽
#Preview { ContentView() }
