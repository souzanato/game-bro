# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

if Rails.env == 'development'
  users = [
    { full_name: "Ana Bezerra", email: "ana.bezerra@example.com", password: "Senha123!1", password_confirmation: "Senha123!1" },
    { full_name: "Bruno Andrade", email: "bruno.andrade@example.com", password: "Senha123!2", password_confirmation: "Senha123!2" },
    { full_name: "Carla Moura", email: "carla.moura@example.com", password: "Senha123!3", password_confirmation: "Senha123!3" },
    { full_name: "Diego Farias", email: "diego.farias@example.com", password: "Senha123!4", password_confirmation: "Senha123!4" },
    { full_name: "Elaine Castro", email: "elaine.castro@example.com", password: "Senha123!5", password_confirmation: "Senha123!5" },
    { full_name: "Felipe Gusmão", email: "felipe.gusmao@example.com", password: "Senha123!6", password_confirmation: "Senha123!6" },
    { full_name: "Gabriela Pires", email: "gabriela.pires@example.com", password: "Senha123!7", password_confirmation: "Senha123!7" },
    { full_name: "Henrique Lemos", email: "henrique.lemos@example.com", password: "Senha123!8", password_confirmation: "Senha123!8" },
    { full_name: "Isabela Torres", email: "isabela.torres@example.com", password: "Senha123!9", password_confirmation: "Senha123!9" },
    { full_name: "João Siqueira", email: "joao.siqueira@example.com", password: "Senha123!10", password_confirmation: "Senha123!10" },
    { full_name: "Karen Duarte", email: "karen.duarte@example.com", password: "Senha123!11", password_confirmation: "Senha123!11" },
    { full_name: "Lucas Vidal", email: "lucas.vidal@example.com", password: "Senha123!12", password_confirmation: "Senha123!12" },
    { full_name: "Marina Goulart", email: "marina.goulart@example.com", password: "Senha123!13", password_confirmation: "Senha123!13" },
    { full_name: "Nathan Albuquerque", email: "nathan.albuquerque@example.com", password: "Senha123!14", password_confirmation: "Senha123!14" },
    { full_name: "Olivia Mendes", email: "olivia.mendes@example.com", password: "Senha123!15", password_confirmation: "Senha123!15" },
    { full_name: "Paulo Silveira", email: "paulo.silveira@example.com", password: "Senha123!16", password_confirmation: "Senha123!16" },
    { full_name: "Queila Ramos", email: "queila.ramos@example.com", password: "Senha123!17", password_confirmation: "Senha123!17" },
    { full_name: "Rafael Tavares", email: "rafael.tavares@example.com", password: "Senha123!18", password_confirmation: "Senha123!18" },
    { full_name: "Sabrina Monteiro", email: "sabrina.monteiro@example.com", password: "Senha123!19", password_confirmation: "Senha123!19" },
    { full_name: "Tiago Neves", email: "tiago.neves@example.com", password: "Senha123!20", password_confirmation: "Senha123!20" },
    { full_name: "Ursula Nascimento", email: "ursula.nascimento@example.com", password: "Senha123!21", password_confirmation: "Senha123!21" },
    { full_name: "Vitor Camargo", email: "vitor.camargo@example.com", password: "Senha123!22", password_confirmation: "Senha123!22" },
    { full_name: "Wesley Rocha", email: "wesley.rocha@example.com", password: "Senha123!23", password_confirmation: "Senha123!23" },
    { full_name: "Ximena Paiva", email: "ximena.paiva@example.com", password: "Senha123!24", password_confirmation: "Senha123!24" },
    { full_name: "Yago Brito", email: "yago.brito@example.com", password: "Senha123!25", password_confirmation: "Senha123!25" },
    { full_name: "Zuleica Prado", email: "zuleica.prado@example.com", password: "Senha123!26", password_confirmation: "Senha123!26" },
    { full_name: "Afonso Cardoso", email: "afonso.cardoso@example.com", password: "Senha123!27", password_confirmation: "Senha123!27" },
    { full_name: "Beatriz Diniz", email: "beatriz.diniz@example.com", password: "Senha123!28", password_confirmation: "Senha123!28" },
    { full_name: "César Porto", email: "cesar.porto@example.com", password: "Senha123!29", password_confirmation: "Senha123!29" },
    { full_name: "Diana Cláudio", email: "diana.claudio@example.com", password: "Senha123!30", password_confirmation: "Senha123!30" },
    { full_name: "Eduardo Reis", email: "eduardo.reis@example.com", password: "Senha123!31", password_confirmation: "Senha123!31" },
    { full_name: "Fabiana Martins", email: "fabiana.martins@example.com", password: "Senha123!32", password_confirmation: "Senha123!32" },
    { full_name: "Gustavo Avelar", email: "gustavo.avelar@example.com", password: "Senha123!33", password_confirmation: "Senha123!33" },
    { full_name: "Helena Furtado", email: "helena.furtado@example.com", password: "Senha123!34", password_confirmation: "Senha123!34" },
    { full_name: "Igor Brittes", email: "igor.brittes@example.com", password: "Senha123!35", password_confirmation: "Senha123!35" },
    { full_name: "Julia Campos", email: "julia.campos@example.com", password: "Senha123!36", password_confirmation: "Senha123!36" },
    { full_name: "Kaique Soares", email: "kaique.soares@example.com", password: "Senha123!37", password_confirmation: "Senha123!37" },
    { full_name: "Lorena Matos", email: "lorena.matos@example.com", password: "Senha123!38", password_confirmation: "Senha123!38" },
    { full_name: "Maurício Pimenta", email: "mauricio.pimenta@example.com", password: "Senha123!39", password_confirmation: "Senha123!39" },
    { full_name: "Natália Braga", email: "natalia.braga@example.com", password: "Senha123!40", password_confirmation: "Senha123!40" },
    { full_name: "Otávio Salles", email: "otavio.salles@example.com", password: "Senha123!41", password_confirmation: "Senha123!41" },
    { full_name: "Patrícia Moraes", email: "patricia.moraes@example.com", password: "Senha123!42", password_confirmation: "Senha123!42" },
    { full_name: "Quércia Barros", email: "quercia.barros@example.com", password: "Senha123!43", password_confirmation: "Senha123!43" },
    { full_name: "Renato Figueira", email: "renato.figueira@example.com", password: "Senha123!44", password_confirmation: "Senha123!44" },
    { full_name: "Sara Esteves", email: "sara.esteves@example.com", password: "Senha123!45", password_confirmation: "Senha123!45" },
    { full_name: "Thiago Valença", email: "thiago.valenca@example.com", password: "Senha123!46", password_confirmation: "Senha123!46" },
    { full_name: "Uelinton Peixoto", email: "uelinton.peixoto@example.com", password: "Senha123!47", password_confirmation: "Senha123!47" },
    { full_name: "Viviane Luz", email: "viviane.luz@example.com", password: "Senha123!48", password_confirmation: "Senha123!48" },
    { full_name: "Willian Torres", email: "willian.torres@example.com", password: "Senha123!49", password_confirmation: "Senha123!49" },
    { full_name: "Xavier Mourão", email: "xavier.mourao@example.com", password: "Senha123!50", password_confirmation: "Senha123!50" },
    { full_name: "Yasmin Correia", email: "yasmin.correia@example.com", password: "Senha123!51", password_confirmation: "Senha123!51" },
    { full_name: "Zeca Roldão", email: "zeca.roldao@example.com", password: "Senha123!52", password_confirmation: "Senha123!52" },
    { full_name: "Aline Nobre", email: "aline.nobre@example.com", password: "Senha123!53", password_confirmation: "Senha123!53" },
    { full_name: "Bráulio Sampaio", email: "braulio.sampaio@example.com", password: "Senha123!54", password_confirmation: "Senha123!54" },
    { full_name: "Cíntia Abreu", email: "cintia.abreu@example.com", password: "Senha123!55", password_confirmation: "Senha123!55" },
    { full_name: "Danilo Quintana", email: "danilo.quintana@example.com", password: "Senha123!56", password_confirmation: "Senha123!56" },
    { full_name: "Elisa Mourinha", email: "elisa.mourinha@example.com", password: "Senha123!57", password_confirmation: "Senha123!57" },
    { full_name: "Fernando Meira", email: "fernando.meira@example.com", password: "Senha123!58", password_confirmation: "Senha123!58" },
    { full_name: "Guilherme Paes", email: "guilherme.paes@example.com", password: "Senha123!59", password_confirmation: "Senha123!59" },
    { full_name: "Heloísa Freire", email: "heloisa.freire@example.com", password: "Senha123!60", password_confirmation: "Senha123!60" },
    { full_name: "Ian Proença", email: "ian.proenca@example.com", password: "Senha123!61", password_confirmation: "Senha123!61" },
    { full_name: "Joana Barreto", email: "joana.barreto@example.com", password: "Senha123!62", password_confirmation: "Senha123!62" },
    { full_name: "Kauã Pereira", email: "kaua.pereira@example.com", password: "Senha123!63", password_confirmation: "Senha123!63" },
    { full_name: "Larissa Fonseca", email: "larissa.fonseca@example.com", password: "Senha123!64", password_confirmation: "Senha123!64" },
    { full_name: "Matheus Carvalho", email: "matheus.carvalho@example.com", password: "Senha123!65", password_confirmation: "Senha123!65" },
    { full_name: "Nicole Sardenberg", email: "nicole.sardenberg@example.com", password: "Senha123!66", password_confirmation: "Senha123!66" },
    { full_name: "Orlando Freitas", email: "orlando.freitas@example.com", password: "Senha123!67", password_confirmation: "Senha123!67" },
    { full_name: "Priscila Honorato", email: "priscila.honorato@example.com", password: "Senha123!68", password_confirmation: "Senha123!68" },
    { full_name: "Quésia Linhares", email: "quesia.linhares@example.com", password: "Senha123!69", password_confirmation: "Senha123!69" },
    { full_name: "Rogério Paixão", email: "rogerio.paixao@example.com", password: "Senha123!70", password_confirmation: "Senha123!70" },
    { full_name: "Sâmia Marcondes", email: "samia.marcondes@example.com", password: "Senha123!71", password_confirmation: "Senha123!71" },
    { full_name: "Tomás Guedes", email: "tomas.guedes@example.com", password: "Senha123!72", password_confirmation: "Senha123!72" },
    { full_name: "Ulisses Braga", email: "ulisses.braga@example.com", password: "Senha123!73", password_confirmation: "Senha123!73" },
    { full_name: "Valéria Mendes", email: "valeria.mendes@example.com", password: "Senha123!74", password_confirmation: "Senha123!74" },
    { full_name: "Wagner Couto", email: "wagner.couto@example.com", password: "Senha123!75", password_confirmation: "Senha123!75" },
    { full_name: "Xuxa Ferreira", email: "xuxa.ferreira@example.com", password: "Senha123!76", password_confirmation: "Senha123!76" },
    { full_name: "Yuri Trindade", email: "yuri.trindade@example.com", password: "Senha123!77", password_confirmation: "Senha123!77" },
    { full_name: "Zoraide Campos", email: "zoraide.campos@example.com", password: "Senha123!78", password_confirmation: "Senha123!78" },
    { full_name: "Adriano Vilela", email: "adriano.vilela@example.com", password: "Senha123!79", password_confirmation: "Senha123!79" },
    { full_name: "Bia Rosado", email: "bia.rosado@example.com", password: "Senha123!80", password_confirmation: "Senha123!80" },
    { full_name: "Caio Ferraz", email: "caio.ferraz@example.com", password: "Senha123!81", password_confirmation: "Senha123!81" },
    { full_name: "Denise Coutinho", email: "denise.coutinho@example.com", password: "Senha123!82", password_confirmation: "Senha123!82" },
    { full_name: "Enzo Barreiras", email: "enzo.barreiras@example.com", password: "Senha123!83", password_confirmation: "Senha123!83" },
    { full_name: "Fátima Linhares", email: "fatima.linhares@example.com", password: "Senha123!84", password_confirmation: "Senha123!84" },
    { full_name: "Giovana Mota", email: "giovana.mota@example.com", password: "Senha123!85", password_confirmation: "Senha123!85" },
    { full_name: "Heitor Mesquita", email: "heitor.mesquita@example.com", password: "Senha123!86", password_confirmation: "Senha123!86" },
    { full_name: "Ingrid Lopes", email: "ingrid.lopes@example.com", password: "Senha123!87", password_confirmation: "Senha123!87" },
    { full_name: "Jonas Cardozo", email: "jonas.cardozo@example.com", password: "Senha123!88", password_confirmation: "Senha123!88" },
    { full_name: "Katia Mourão", email: "katia.mourao@example.com", password: "Senha123!89", password_confirmation: "Senha123!89" },
    { full_name: "Luiz Fernando Ribeiro", email: "luiz.fernando.ribeiro@example.com", password: "Senha123!90", password_confirmation: "Senha123!90" },
    { full_name: "Martha Peçanha", email: "martha.pecanha@example.com", password: "Senha123!91", password_confirmation: "Senha123!91" },
    { full_name: "Nelson Teixeira", email: "nelson.teixeira@example.com", password: "Senha123!92", password_confirmation: "Senha123!92" },
    { full_name: "Otília França", email: "otilia.franca@example.com", password: "Senha123!93", password_confirmation: "Senha123!93" },
    { full_name: "Patrick Assis", email: "patrick.assis@example.com", password: "Senha123!94", password_confirmation: "Senha123!94" },
    { full_name: "Quintino Ribeiro", email: "quintino.ribeiro@example.com", password: "Senha123!95", password_confirmation: "Senha123!95" },
    { full_name: "Rita Moura", email: "rita.moura@example.com", password: "Senha123!96", password_confirmation: "Senha123!96" },
    { full_name: "Samuel Duarte", email: "samuel.duarte@example.com", password: "Senha123!97", password_confirmation: "Senha123!97" },
    { full_name: "Tainá Vasques", email: "taina.vasques@example.com", password: "Senha123!98", password_confirmation: "Senha123!98" },
    { full_name: "Ubirajara Lopes", email: "ubirajara.lopes@example.com", password: "Senha123!99", password_confirmation: "Senha123!99" },
    { full_name: "Vitória Serafim", email: "vitoria.serafim@example.com", password: "Senha123!100", password_confirmation: "Senha123!100" }
  ]

  users.each_with_index do |user, index|
    begin
      puts "Usuário #{index+1} / #{users.count}"
      user = User.new(user)
      user.skip_confirmation!
      user.save
    rescue Exception => e
      byebug
    end
  end
end
