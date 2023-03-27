# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rake db:seed (or created alongside the db with db:setup).
#
# Examples:
#
#   cities = City.create([{ name: 'Chicago' }, { name: 'Copenhagen' }])
#   Mayor.create(name: 'Emanuel', city: cities.first)
#

# Admin
Admin.delete_all
Admin.create!(:email => "admin@atamalaw.com", :password => "secret", :password_confirmation => "secret")

# Main Services
Service.delete_all
s = Service.new(:name => "Anti-trust and Competition")
s.headline = "Atama Law recognizes the importance of competition in a dynamic economy. That is why our skilled legal team specializes in Anti-trust and Competition law, assisting businesses in navigating complicated legal laws and guaranteeing a fair playing field for all."
s.description = "<p>We work relentlessly to safeguard our clients' interests and reputations, as well as to promote fair competition practices. Our team has the competence to create bespoke solutions that match the particular needs of our customers, from merger assessments to cartel investigations. We have a strong track record of success in settling Anti-trust and Competition challenges due to our aggressive and results-driven approach.</p>"
s.image = Rails.root.join("test/fixtures/files/services/anti_trust.png").open
s.save!

s = Service.new(:name => "Banking and Finance")
s.headline = "Atama Law has a track record of representing both lenders and borrowers in some of Indonesia's most complicated and high-profile transactions. Our knowledgeable attorneys provide complete legal counsel for syndicated, club, and bilateral loan agreements, as well as security documents for both lenders and borrowers."
s.description = "<p>We are committed to providing exceptional service and take a proactive approach to ensuring our clients achieve their most key objectives - obtaining facilities and closing the transaction. Our attorneys are experts in vigorous negotiation, advocating for the interests of our clients, whether they are borrowers or lenders. We work closely with the counterpart's counsel to find innovative solutions that benefit all parties involved in the transaction.</p>"
s.image = Rails.root.join("test/fixtures/files/services/banking_finance.png").open
s.save!

s = Service.new(:name => "Capital Market")
s.headline = "Atama Law provides extensive legal support for equity and debt offerings, both onshore and offshore, including high yield and investment grade offerings. We advise issuers and underwriters on bond, note, and other debt security issuances, as well as restructurings and refinancing transactions."
s.description = %q{
<p>Our lawyers also advise on IPOs, secondary offerings, and other equity issuances, representing clients across diverse industries, such as technology, energy, finance, and healthcare.</p>
<p>We understand that each capital market transaction is unique, and we tailor our legal solutions to meet the specific needs of our clients. Our team is committed to delivering exceptional service, working closely with our clients to achieve their objectives while mitigating risk.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/capital_market.png").open
s.save!

s = Service.new(:name => "Corporate Commercial & Mergers and Acquisition")
s.headline = "Atama law serves as a trusted advisor to business and commercial clients in a variety of industries. We are professionals at navigating the complicated legal environment of mergers and acquisitions (M&A), offering bespoke solutions to each client's specific needs."
s.description = %q{
<p>We provide full legal advice and support in the area of mergers and acquisitions, from transaction structure through due diligence, and negotiation to closing.</p>
<p>We represent buyers, sellers, and investors in both domestic and cross-border transactions, and our expertise spans a broad range of verticals, including technology, finance, healthcare, and energy.</p>
<p>Whether you are a start-up, a mid-sized enterprise, or a multinational corporation, our lawyers are committed to delivering exceptional service and results. Trust us to help you navigate the complexities of corporate and commercial law and achieve your strategic objectives.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/corporate_commercial.png").open
s.save!

s = Service.new(:name => "Dispute Settlements")
s.headline = "Atama Law offers a highly skilled and committed team of litigators that specialize in dispute resolution. We recognize that legal disputes can be both time-consuming and expensive, and we work relentlessly to assist our clients in resolving their disputes in a timely and cost-effective way."
s.description = %q{
<p>We have a track record of successfully representing clients in a variety of conflicts, including commercial, civil, criminal, and administrative cases.</p>
<p>Our lawyers are experienced in all kinds of dispute resolution, including litigation, arbitration, and mediation, and we use this knowledge to decide the best course of action for each specific case. We understand the value of solid relationships between parties and seek to find amicable solutions wherever feasible. Our team is dedicated to providing outstanding service and getting the best possible results for our clients.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/dispute_settlements.png").open
s.save!

s = Service.new(:name => "Debt Collection, Debt Restructuring and Bankruptcy")
s.headline = "We specializes in corporate debt restructuring and bankruptcy, offering legal representation and advice to businesses in negotiating and restructuring debt arrangements in order to avoid bankruptcy and retain financial stability."
s.description = %q{
<p>We have considerable experience defending both creditors and debtors in these complicated situations, and we use our bankruptcy law skills to establish and implement successful legal strategies.</p>
<p>Our experienced attorneys understand the unique challenges that businesses in financial trouble confront and collaborate with clients to create tailored legal solutions to fit their specific needs. We understand the significance of maintaining positive relationships among all parties involved and seek to find mutually beneficial solutions in all situations.</p>
<p>Whether representing creditors or debtors, our team is committed to delivering exceptional service and achieving the best possible outcomes for our clients. Trust us to provide the legal support you need to succeed in the dynamic world of corporate debt restructuring and bankruptcy law.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/debt_collection.png").open
s.save!

s = Service.new(:name => "Intellectual Property")
s.headline = "We understand the critical role that intellectual property plays in driving innovation and business success. That's why our team of skilled attorneys is dedicated to providing comprehensive and innovative solutions to help our clients protect and maximize the value of their intellectual property assets."
s.description = %q{
<p>We provide an array of intellectual property legal services, including patents, trademarks, copyrights, trade secrets, and licensing.</p>
<p>Our lawyers work with our clients closely to understand their specific needs and design customized solutions to safeguard their intellectual property assets.</p>
<p>We have significant expertise advising clients in a wide range of industries, including technology, pharmaceuticals, entertainment, and consumer products. Our team also has a thorough grasp of the regulatory frameworks that regulate intellectual property rights in Indonesia, allowing us to offer customers professional advice and help on navigating complicated legal environments.</p>
<p>Whether you are seeking to protect your intellectual property assets, enforce your rights, or negotiate a licensing agreement, our team is committed to delivering exceptional service and achieving the best possible outcomes for our clients.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/intellectual_property.png").open
s.save!

s = Service.new(:name => "Projects, Resources and Energy")
s.headline = "We have vast expertise advising on complicated transactions in areas such as oil and gas, mining, electricity, and infrastructure. Our firm offers a comprehensive variety of legal services, including project development, financing, mergers & acquisitions, and dispute resolution."
s.description = %q{
<p>We have involved on energy and infrastructure projects in Indonesia, and our lawyers understand the regulatory and commercial concerns that influence these industries, including those who have sought exploring to renewable energy projects such as wind, solar, and geothermal power.</p>
<p>We at, Atama Law, understand that the development and implementation of clean energy projects is an important component of global efforts to address climate change, and we are committed to supporting our clients in their efforts to develop sustainable energy solutions.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/project_resources.png").open
s.save!

s = Service.new(:name => "Real-Estate")
s.headline = "Our law firm is committed to delivering exceptional legal services to clients in the real estate sector. We offer a broad range of legal services, including real estate purchase and disposal, development, leasing, financing, and management."
s.description = %q{
<p>Our experienced team of lawyers is well-versed in commercial, residential, and mixed-use properties.</p>
<p>We recognize the complexities of real estate transactions and seek to deliver realistic and creative legal solutions that match our clients' business objectives while limiting risk.</p>
<p>We also advise on regulatory compliance, land use, zoning, and environmental challenges in our real estate practice. We are committed to remaining current on the newest regulatory changes and real estate market trends, including sustainable and green building initiatives.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/real_estate.png").open
s.save!

s = Service.new(:name => "Tax and Finance")
s.headline = "Our experienced team of lawyers has extensive knowledge and expertise in Indonesian tax laws and regulations, allowing us to provide customers with comprehensive and effective tax advice and solutions."
s.description = %q{
<p>We guide clients through the complexity of Indonesian tax laws, regulations, and procedures, such as tax planning, compliance, transfer pricing, and tax incentives.</p>
<p>We also assist with tax-related disputes and litigation, including representation before tax authorities and Tax Courts. We endeavour to minimize our clients' exposures while still adhering to all applicable tax rules and regulations. We are well-positioned to serve our clients with high-quality legal services in this area due to our considerable expertise and knowledge of the Indonesian tax system.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/tax_finance.png").open
s.save!

s = Service.new(:name => "Labour and Employment")
s.headline = "Atama Law recognizes that the modern workplace is continuously changing, and companies must negotiate complex legal issues in order to safeguard their businesses and people. We offer full labor and employment law services, including employment agreements, collective agreements, employee handbooks, and other workplace policies."
s.description = %q{
<p>Our experienced team of lawyers advises on a wide range of employment-related matters, including discrimination, harassment, wage and hour disputes, non-compete agreements, and wrongful termination cases.</p>
<p>We give proactive legal assistance to employers to assist them in avoiding future litigation, and we have a solid track record of defending companies in labor disputes before industrial courts.</p>
<p>We engage closely with our clients to deliver realistic, business-oriented solutions that assist them in meeting their goals while avoiding risk. Because of our dedication to excellence and attention to detail, we are the go-to firm for businesses seeking the finest quality labor and employment legal services. You can rely on us to offer you with the legal assistance you require to thrive in the ever-changing world of labor and employment law.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/employment.png").open
s.save!

s = Service.new(:name => "Private Equity and Venture Capital")
s.headline = "We are committed to providing private equity and venture capital clients with excellent legal advice on all areas of their investments. Our skilled team of lawyers has advised investors and portfolio companies on a variety of transactions, including early-stage investments, growth equity, buyouts, and mergers and acquisitions."
s.description = %q{
<p>Our services include structuring and negotiating investment terms, conducting due diligence, and advising on corporate governance and regulatory compliance. We collaborate extensively with our clients to understand their specific investment strategy and risk tolerance, and then provide customised legal solutions to assist them accomplish their objectives.</p>
<p>In addition to transactional work, we provide our clients continuous legal assistance throughout the life cycle of their investments. We provide guidance on a variety of issues, including exits and liquidations, disputes, and regulatory compliance. Our deep understanding of the private equity and venture capital industry allows us to provide strategic, practical advice that helps our clients stay ahead of the competition.</p>
}
s.image = Rails.root.join("test/fixtures/files/services/private_equity.png").open
s.save!

# Other Services
Industry.delete_all
i = Industry.new(:name => "Acquisitions and operations of private and commercial jets")
i.caption = "small, medium, medium-large and large jets"
i.headline = "The acquisition and operation of private and commercial airplanes necessitates a thorough grasp of the industry's legal and business aspects. Our business combines knowledge in both sectors to provide our customers a comprehensive variety of services and assistance to help them make informed decisions and accomplish their objectives in this dynamic and exciting industry."
i.description = %q{
<p>We help clients purchase private and commercial planes by drafting purchase agreements, conducting due diligence, and navigating complicated regulatory procedures.</p>
<p>In addition, we counsel clients on business matters such as insurance coverage, financing, and leasing arrangements to assist them maximize the value of their investment while minimizing risks and complying with all legal and regulatory requirements.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/private_jets.png").open
i.save!

i = Industry.new(:name => "Enterprise and Domestic Supports")
i.caption = "including Micro, Small and Medium Enterprises, and State-Owned Enterprises"
i.headline = "Our firm provides full legal support for enterprise and domestic business ventures of all sizes, from micro-businesses to state-owned enterprises. We understand the difficulties and complexity of doing business in today's fast-paced global environment, and our experienced team is committed to assisting our customers in reaching their goals."
i.description = %q{
<p>Our focus on micro, small, and medium-sized companies (MSMEs) reflect our dedication to assisting local businesses in developing and growing. We understand the unique challenges that small businesses encounter and provide legal representation to assist them in overcoming barriers and achieving their business goals. We also give legal counsel to state-owned firms, ensuring that they follow all required requirements while increasing operational efficiency and profitability.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/enterprise_domestic_support.png").open
i.save!

i = Industry.new(:name => "Family Business and Inheritance")
i.headline = "Atama Law recognizes that family businesses frequently need one-of-a-kind legal solutions that balance the interests of the family and the business. We give full legal support to business families, assisting them in navigating the legal intricacies of running a successful organization while also safeguarding their wealth and legacy for future generations."
i.description = %q{
<p>In the area of inheritance, our team of skilled lawyers provide a range of services, including estate planning, asset protection, and succession planning. Further, our team also assists with the day-to-day operations of their group companies, such as M&A activities, corporate governance, regulatory compliance, and dispute resolution.</p>
<p>Our goal is to help families plan for the future and ensure that their hard-earned wealth is preserved for generations to come.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/family_business.png").open
i.save!

i = Industry.new(:name => "In-bound and Outbound Investments")
i.headline = "When businesses expand and seek prospects beyond their borders, managing the legal and regulatory requirements of foreign governments may be a complicated and difficult undertaking. Our law firm can help businesses with both inbound and outbound investments, offering full legal support throughout the investment process."
i.description = %q{
<p>For in-bound investments, we assist clients in navigating the complicated regulatory and legal landscape to achieve compliance with all applicable laws and regulations. We advise on deal structure, contract negotiations, and regulatory filings. Our team has a thorough awareness of the legal and commercial environments of the countries where our clients wish to invest, ensuring that they receive the finest legal advice possible.</p>
<p>For outbound investments, we work closely with clients to find possibilities in international markets and advise on the best investment structures. We support clients in navigating overseas jurisdictions' legal and regulatory requirements, such as compliance with foreign investment laws, tax laws, and labor regulations. Our mission is to give customers with the legal assistance they require to achieve their investment goals while minimizing risk in their global expansion endeavours.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/inbound_outbound.png").open
i.save!

i = Industry.new(:name => "Start-Up Connections and Investments")
i.headline = "We are focused on supporting startups in growing by connecting them with the ideal investors and offering legal counsel on their investment strategy. We provide unique insights and viewpoints that can assist our clients realize their goals given to our extensive network of investors and established partnerships with startup groups."
i.description = %q{
<p>We understand the difficulties of identifying the best investment opportunities as a startup, and our team is prepared to assist our clients in connecting with the right investors in order to get funding for their ventures.</p>
<p>We also regularly interact with investors that want to find great startups and make well-informed investment decisions. To protect our clients' interests, we deliver guidance and assistance throughout the investing process, from completing due diligence to drafting investment agreements.</p>
<p>At Atama Law, we are passionate about helping startups and investors succeed, and we take pride in being a valuable partner in their journey towards growth and success.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/start-up.png").open
i.save!

i = Industry.new(:name => "Offshore citizenship/residence by investment programs")
i.headline = "We have experienced professional advising clients on offshore citizenship and residency programs via investment. We recognize that the worldwide market for such programs is complicated and ever-changing, which is why we collaborate closely with our international network of specialists to deliver tailored solutions for our clients."
i.description = %q{
<p>We understand the difficulties of identifying the best investment opportunities as a startup, and our team is prepared to assist our clients in connecting with the right investors in order to get funding for their ventures.</p>
<p>In addition to our legal experience, we have built partnerships with trustworthy specialists in key offshore jurisdictions. We can give our clients with seamless access to a variety of services, such as immigration advice, tax planning, and asset management, courtesy to this network. We are dedicated to assisting our clients in navigating the difficult environment of offshore citizenship and residence, as well as providing the best level of service and assistance throughout the process.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/offshore_citizenship.png").open
i.save!

i = Industry.new(:name => "Tax and financial modelling, valuation, due diligences and supports")
i.headline = "In collaboration with highly experienced tax and financial professionals in various we provide outstanding tax and financial modeling, valuation, financial and tax due diligence and other related support services to our clients."
i.description = %q{
<p>Our team also offers ongoing support to help our clients navigate complex financial and tax issues, ensuring that they are always up to date on the latest regulatory requirements and industry best practices. With our partnership and expertise, we strive to provide our clients with the highest quality services and solutions to achieve their financial goals.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/tax_financial_modeling.png").open
i.save!

i = Industry.new(:name => "Translation and Corporate Secretarial Services")
i.headline = "Our translation and corporate secretarial services enable our clients to operate efficiently and effectively while maintaining compliance with local laws and regulations."
i.description = %q{
<p>Our team of linguists and legal experts provides professional translation services for legal, business, and other documents in various languages, ensuring that our clients can communicate effectively and efficiently with their partners, clients, and stakeholders, and particularly, complying with the relevant regulatory requirements.</p>
<p>In addition, we also offer corporate secretarial services to assist our clients in meeting corporate governance and regulatory standards. Our team assists with the preparation and submission of required documents such as business registrations, annual reports, disclosure statements and board resolutions.</p>
}
i.image = Rails.root.join("test/fixtures/files/industries/translation.png").open
i.save!

# Attorneys
Attorney.delete_all
a = Attorney.new(:name => "Richi Armando Sheyoputra", :email => "richi.sheyoputra@mp-asia.com")
a.title = "Managing Partner"
a.profile = %q{
<p>Richi is a Partner and Co-Founder of Atama Law.</p>
<p>Richi has been practising as a corporate and commercial lawyer for more than 12 years, and has been advising and assisting clients on legal matters from day-to-day business operation to complex transactions.</p>
<p>Richi’s areas of practice are mergers and acquisitions, inbound and outbound investments, venture capital and private equity, data, media and technology, intellectual property rights, privilege legal services, and risk and compliance advisories.</p>
<p>Richi completed his Bachelor of Law (2008) in the University of Surabaya in 3.5 years and earned his Master of Law in Media and IT Law (2009) from the University of New South Wales, Sydney, Australia.</p>
<p>Richi is a qualified lawyer and admitted by the Indonesian Advocates Association (Perhimpunan Advokat Indonesia or PERADI), and certified as Data Protection Officer by Indonesia Data Privacy Professional Association. Richi is also a member of Indonesian Cyber Law Community (ICLC).</p>
}
a.image = Rails.root.join("test/fixtures/files/team/richie.png").open
a.save!

a = Attorney.new(:name => "Pria Swadiri Alamsyah", :email => "pria.swadiri@mp-asia.com")
a.title = "Senior Partner"
a.profile = %q{
<p>Pria is a Partner and Co-Founder of Atama Law.</p>
<p>With 18 years of experience in the legal industry, Pria has established himself as a seasoned legal professional in the field of law and finance in Indonesia. Throughout his career, he has been extensively involved in various aspects of mergers and acquisitions, direct and strategic investments, capital markets, and restructuring deals, both in conventional and Islamic financing. His expertise in these areas has made him a sought-after professional in the industry.</p>
<p>Pria is an active member of the Advocate community at the Indonesian Advocates Association (PERADI) and a registered Indonesian Capital Market Legal Consultant with the Indonesian Financial Authority Services (OJK). Pria is also a member of the Indonesian Capital Market Legal Consultant Association (HKHPM).</p>
<p>Pria educational background includes a Bachelor of Law degree from the University of Pelita Harapan (2005), a Diploma in Islamic Finance from the Chartered Institute of Management Accountants (2009), and a Master of Commercial Law from Melbourne Law School (2010). He was named as the ‘Commended External Counsel of the Year 2017’ by the In-House Community, in Hong Kong.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/pria.png").open
a.save!

a = Attorney.new(:name => "Rian Mochtar Aziz Thamrin", :email => "rian.mochtar@mp-asia.com")
a.title = "Co-Founder"
a.profile = %q{
<p>Rian is a Co-Founder of Atama Law.</p>
<p>Rian is a seasoned litigation and employment lawyer and has been practising for more than 12 years and has been advising and assisting clients on various matters both in civil law and criminal law proceedings. Rian has also advised many clients in employment related matter ranging from day-to-day employment law queries to handling various mass termination of employment for various start-ups and state-owned enterprises to handling labor union issues and strikes.</p>
<p>Rian completed his Bachelor of Law (2011) at the University of Indonesia in 3.5 years and earned his Master of Law in Business Law (2014) from Gadjah Mada University. Rian also has a Diploma in Law from the University of London (2010).</p>
<p>Rian is a qualified lawyer and admitted by the Indonesian Advocates Association (Perhimpunan Advokat Indonesia or PERADI), and an active member of the Indonesian Employment Lawyer Association.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/rian.png").open
a.save!

a = Attorney.new(:name => "Togap Eduard", :email => "togap.eduard@mp-asia.com")
a.title = "Of-Counsel"
a.profile = %q{
<p>Togap started his career as an in-house counsel in one of Indonesia's leading property development companies. Prior to his role at Atama Law, he gained over 12 years of experience as a lawyer in various Indonesian corporate and litigation law firms.</p>
<p>His main areas of practice include civil and commercial litigation. He also specialized in real estate & property and was a project manager for a major land acquisition project of one of the largest multinational mining companies.</p>
<p>Togap holds a degree in law, majoring in civil law, from Atma Jaya Catholic University, Indonesia. In 2016, he earned a master’s degree in Advanced Studies in International Civil and Commercial Law from Leiden University, the Netherlands.</p>
<p>Togap is admitted to Perhimpunan Advokat Indonesia (Indonesian Bar Association) (PERADI). Togap is a native Indonesian speaker who is fluent in English, and possesses proficiency in both languages.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/togap.png").open
a.save!

a = Attorney.new(:name => "Arianne Astrinia", :email => "arianne.astrinia@mp-asia.com")
a.title = "Of-Counsel"
a.profile = %q{
<p>Anne graduated from Universitas Indonesia in 2014 and is registered as a member of Indonesian Bar Association (PERADI).</p>
<p>During her almost 8 years of experience working as lawyer in Indonesia, Anne has represented both local and international clients on various general corporate matters, mergers and acquisitions, foreign and domestic investments, and capital markets.</p>
<p>Matters she handled include advising on merger and acquisition, preparing documentation for mutual funds registration and restructuring, assisting in an initial public offering and a global tender offer, and negotiating transaction agreements such as cooperation agreement, conditional sale and purchase agreements, share subscription agreements and any other agreements that are required to implement the agreed structure.</p>
<p>Prior to joining Atama Law, she was a senior associate at SKSH Law.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/arianne.png").open
a.save!

a = Attorney.new(:name => "Andra Aditika Novanka", :email => "andra.novanka@mp-asia.com")
a.title = "Associate"
a.profile = %q{
<p>Andra graduated from Universitas Padjadjaran, Bandung, in 2019. During his study, he participated in international moot court competitions, and played an active role in several organizations, including Asian Law Students’ Association, Moot Court Society and the Student Executive Board.</p>
<p>Andra has been representing multi-national companies and assisting them in numerous corporate and commercial transactions, including acquisitions, corporate restructuring, and legal due diligence processes in Indonesia.</p>
<p>Andra has been assisting the partners of the firm in advising financial technology companies, insurance brokerage and insurance companies, as well as multi finance companies under the auspices of the Otoritas Jasa Keuangan (OJK).</p>
<p>Andra has had a valuable experience to be seconded at one of the biggest e-commerce enablers in Southeast Asia and provides legal assistance for the operation of the company.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/andra.png").open
a.save!

a = Attorney.new(:name => "Kaiji Pangihutan", :email => "kaiji.natanael@mp-asia.com")
a.title = "Trainee"
a.profile = %q{
<p>Kaiji Natanael Pangihutan is a part-time Legal Intern at Atama Law in association with Miura and Partners.</p>
<p>He is currently on his final-year as a law student at Universitas Padjadjaran with specialization on Economic Law. He is an active law student who participated in numerous organizations throughout his studies, such as the Asian Law Students’ Association, Economic Law Students’ Association, and Student Executive Board. Besides, he has also competed in contract drafting competition where he achieved 2nd place overall and won best contract award. As an intern at Atama Law in association with Miura and Partners, he has been contributing on various general corporate matters and legal research on risk and compliance advisories.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/kaiji.png").open
a.save!

a = Attorney.new(:name => "Dona Regina", :email => "dona.napitupulu@mp-asia.com")
a.title = "Trainee"
a.profile = %q{
<p>Dona Regina is a part-time Legal Intern at Atama Law and a final-year law student from Universitas Padjadjaran who concentrate on Transnational Business Law.</p>
<p>She is an active law student who participated in numerous organizations throughout her studies, such as the Asian Law Students’ Association, Moot Court Society, and Association of Transnational Business Law Students. Besides, she also proactively competed and won various national legal competitions, i.e., legal opinion, legal review, and international moot arbitration competitions. Ever since working at Atama Law in association with Miura and Partners, she has been assisting on various general corporate matters, corporate legal due diligence, and legal research for risk and compliance advisories.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/dona.png").open
a.save!

a = Attorney.new(:name => "Maria Satika", :email => "maria.satika@mp-asia.com")
a.title = "Trainee"
a.profile = %q{
<p>Marla is a final year law student focusing on Economic Law at Universitas Padjadjaran who currently works as a legal intern at Atama Law in association with Miura and Partners.</p>
<p>During her academic period, she held a strong organizational background by participating in Economic Law Students’ Association, Moot Court Society, Asian Law Students’ Association and Moot Court Society. She also won international moot court competition back in 2021 and participated in several International Model United Nations. At Atama Law, she is in charge of general corporate matter, legal due diligence, and research of compliance and risk management.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/maria.png").open
a.save!

a = Attorney.new(:name => "Hannaura Diffa Poetri", :email => "hannaura.poetri@mp-asia.com")
a.title = "Trainee"
a.profile = %q{
<p>Hannaura Diffa is a final-year law student from Universitas Padjadjaran who currently work as a legal intern at Atama Law in association with Miura and Partners.</p>
<p>During her academic journey, she actively participated in several students organizations, such as Economic Law Students’ Association, Moot Court Society, and Asian Law Students’ Association. She is highly intrigued by the corporate law as she showcases by competed in both national contract drafting and commercial arbitration competitions. As an intern at Atama Law, she has been contributing on various legal due diligence, risk and compliance advisories, legal researches, and general corporate matters.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/hannaura.png").open
a.save!

a = Attorney.new(:name => "Alma Chesya", :email => "alma.jasmine@mp-asia.com")
a.title = "Trainee"
a.profile = %q{
<p>Alma Chesya is a part-time Legal Intern at Atama Law and a final-year law student from Universitas Brawijaya who concentrate on Economic and Business Law.</p>
<p>She is a forward-thinking law student who is experienced in academic and non-academic activities, on a national and international scale. Throughout her studies she engaged in numerous organizations, such as the Asian Law Students’ Association, Model United Nations Club, and Business Law Community. Besides, she also proactively competed and won national legal competitions such as legal opinion and international moot court competitions. Ever since working at Atama Law in association with Miura and Partners, she has been assisting on various general corporate matters, corporate legal due diligence, and legal research for risk and compliance advisories.</p>
}
a.image = Rails.root.join("test/fixtures/files/team/alma.png").open
a.save!

# Insights
Event.delete_all
9.times do
	e = Event.new(title: FFaker::Lorem.sentence)
	e.headline = FFaker::Lorem.paragraphs(rand(5)+2).join(" ")
	e.description = FFaker::Lorem.paragraphs(rand(5)+2).join(" ")
	e.image = Rails.root.join("test/fixtures/files/events/pic#{rand(3)+1}.png").open
	e.save!
end

