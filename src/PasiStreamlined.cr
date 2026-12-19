macro define_module_group(top_module, submodule, class_name, method_name, content)
  module {{top_module}}
    module {{submodule}}
      class {{class_name}}
        def {{method_name}}
          {{content}}
        end
      end
    end
  end
end

######################################################################################
#                                     Basic DSL                                      #
######################################################################################
# These are the basic tools for the general purpose aspects of the scripting system, #
# that don't cover more complex use cases. For now these are grouped into a module   #
# group for ease of organization.                                                    #
######################################################################################
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.encrire(input), print input
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.encrireln(input), puts input

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ne2(first_noun, second_noun), print "Ne #{first_noun} ou #{second_noun}, "
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.mais2(first_noun, second_noun), puts "mais c'est #{third_noun}."

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.cette2(noun, color), SuccessorDSL.enc("Cette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.maisette2(noun, color), SuccessorDSL.enc("Maisette #{noun} est #{color}. ")
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.sinon2(noun, c1, c2, c3), SuccessorDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.osv2(o, s, v), "(osv #{o} #{s} #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.sov2(s, o, v), "(sov #{s} #{o} #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.vos2(v, o, s), "(vos #{v} #{o} #{s})"

## Uncertain Use
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.vso2(v, o, s), "(vso #{v} #{s} #{o})"

## Lists
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.liste2(*indices), indices

## Specialized Types
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgramo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupeo2(o, s, v), "(obf #{o}, #{s}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgrams2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupes2(s, o, v), "(suf #{s}, #{o}, #{v})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.pgramv2(v, o, s), "(vof #{v}, #{o}, #{s})"
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.ntupev2(v, o, s), "(vof #{v}, #{o}, #{s})"

## Matrice
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.matrice2(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]

### Selectors
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.row1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.col1_2(a, b, c), [a, b, c].sample
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.arr1_2(a, b, c), [a, b, c].sample

## Color Science
#   p1 p2 p3 p4 p5 p6 p7
# r r1 r2 r3 r4 r5 r6 r7
# g g1 g2 g3 g4 g5 g6 g7
# b b1 b2 b3 b4 b5 b6 b7

# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_science(), [[a1, b1, c1, d1, e1, f1, g1, h1, i1], [a2, b2, c2, d2, e2, f2, g2, h2, i2], [a3, b3, c3, d3, e3, f3, g3, h3, i3]]

## Color Selectors
# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_row(a, b, c), [a, b, c].sample
# define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.color_col(a, b, c, d, e, fu, g, h, i), [a, b, c, d, e, fu, g, h, i].sample

## Liminal Selector
define_module_group NibaitoLanguage, SuccessorDSL, PrintingText, self.lim1_2(a, b), [a, b].sample

## Basic Math
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.add1_2(fn, sn), SuccessorDSL.enclg(fn + sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.sub1_2(fn, sn), SuccessorDSL.enclg(fn - sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.div1_2(fn, sn), SuccessorDSL.enclg(fn / sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.mul1_2(fn, sn), SuccessorDSL.enclg(fn * sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.mod1_2(fn, sn), SuccessorDSL.enclg(fn % sn)

## Complex Math
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.expo2(fn, sn), SuccessorDSL.enclg(fn ** sn)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.gcb2(bit_size), SuccessorDSL.enclg(bit_size)
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.gcc2(bit_size, channel_count), SuccessorDSL.enclg((bit_size ** 2) * channel_count)

### Convert probability to odds
define_module_group NibaitoLanguage, SuccessorDSL, PrintingMaths, self.cvo1(probability, from_one), SuccessorDSL.enclg(SuccessorDSL.div(from_one, probability))

################################################################################################
#                            French Terms And Idioms That Might Change                         #
################################################################################################
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.flaner(a, b), puts "Vous flaner pour #{a} a #{b}."
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.buisaut(a, b), puts "Vous buisaut de #{a} a #{b}."

## To hold onto a rock ledge.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.entreintiwadano(a, b), puts "Vous entraintiwadano de #{a} a #{b}."
    
## Break into a portion of the estate of the Atana's at a specific location.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.entreintatana(a, b), puts "Vous entraint de #{a} a #{b}."

## Transfer blood from monster to maid.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.morsurenekku(a, b), puts "Vous manger ana nekku #{a}, souhaitez-vous transferer a #{b}?"
    
## Merci kill a specific dying monster.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.coup_de_grace(a), puts "Vous coupe un coupe de grace sur #{a}."

## Disarm trap at desired location.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.busokaijoplege(a, b), puts "Vous busokaiplege un plege #{a} #{b}."

## Exit current menu and switch to desired menu.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.viola(a), puts "Viola cette menu #{a}, ouvert #{b}."

## Play example scenes ahead of time to know what wrong paths are without risking MC's life.
define_module_group NibaitoLanguage, SuccessorDSL, FrenchLanguage, self.appel_du_vide(a, b), puts "En cette vide, vous mort en #{a}, par #{b}."

#######################################################################################################################
#                                                Dystopian Command Structure                                          #
#######################################################################################################################
# The context of this commaand structure assumes a Franco-Japanese War context in my science fic setting, and         #
# therefore are not intended as a good thing, but representative of how much society has left to go before men and    #
# women are truly equal. Neuter honorifics are a special case, as they can take on a women's form, and yet have all   #
# of the abilities that any male unit can have in campaign structures.                                                #
#                                                                                                                     #
# In context, this specific DSL evolved out of a mental excercise for managing how people change the context around a #
# word rather than the word directly in order to rapidly alter its meaning. Here the "toxic mushroom" being used as   #
# an example to indicate that which contains a literal meaning, and meaning where someone refers to someone as being  #
# a "toxic mushroom."                                                                                                 #
#######################################################################################################################
#                                                Masculine Gender Honorifics                                          #
#######################################################################################################################
# Masculine honorifics are the main honorific system, with the implicit assumption that such units default to         #
# masculine oriented units of command. Women only very recently became able to join resistance paramilitaries in this #
# science fiction setting, with the expectation that they use feminine honorifics. Therefore part of a mens units     #
# training is in detecting infiltrators that are female in gender, and therefore require different processing.        #
#######################################################################################################################
#                                                  Feminine Gender Honorifics                                         #
#######################################################################################################################
# Feminine honorifics largely match the masculine system, except that feminine honorific units are their own system   #
# of command organizationally. This has implications down the road such as the kind of missions they might be sent    #
# on to get information about enemy militaries.                                                                       #
#                                                                                                                     #
# This has sense been baked into general Ahuzacos culture by having otherwise anarchist groups still using said       #
# systems of command when getting information about fascists, and other types of male dominated units.                #
#######################################################################################################################
#                                                    Neuter Gender Honorifics                                         #
#######################################################################################################################
# Nuetral honorifcs are used primarily to refer to machines like AI systems and androids, and noteable for being the  #
# only category where baby AI systems can speak and obey authority when ones honorific is Kun.                        #
#######################################################################################################################

#######################################################################################################################
#                                                  Male Intellgence                                                   #
#######################################################################################################################
define_module_group HonorificActions, Samu, CemotuObjet,         self.fruit(nom_de_fruit), nom_de_fruit     #.strip
define_module_group HonorificActions, Samu, CemotuObjet,       self.viande(nom_de_viande), nom_de_viande    #.strip
define_module_group HonorificActions, Samu, CemotuObjet, self.chaussure(nom_de_chaussure), nom_de_chaussure #.strip

define_module_group HonorificActions, Samu, CemotuSujet,  self.moi(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet,  self.toi(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet,  self.ils(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet, self.ells(acteur), acteur #.strip
define_module_group HonorificActions, Samu, CemotuSujet,  self.noi(acteur), acteur #.strip

define_module_group HonorificActions, Samu, CemotuVerb,   self.mange(food_type),   food_type #.strip
define_module_group HonorificActions, Samu, CemotuVerb, self.coupe(target_type), target_type #.strip

define_module_group HonorificActions, Samu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Samu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Samu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Samu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one} #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one} #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one} #{clause_two}."
define_module_group HonorificActions, Samu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one} #{clause_two}."

define_module_group HonorificActions, Samu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Samu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Samu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Samu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Samu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Samu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Samu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Samu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Samu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Samu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

define_module_group HonorificActions, Hikasu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Hikasu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Hikasu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Hikasu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Hikasu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Hikasu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Hikasu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Hikasu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Hikasu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Hikasu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Hikasu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Hikasu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Hikasu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Hikasu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Hikasu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Hikasu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Hikasu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Sanu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sanu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sanu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sanu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sanu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sanu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sanu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sanu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sanu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sanu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sanu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sanu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sanu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sanu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sanu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sanu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sanu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Senpu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Senpu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Senpu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Senpu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Senpu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Senpu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Senpu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Senpu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Senpu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Senpu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Senpu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Senpu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Senpu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Senpu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Senpu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Senpu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Senpu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Chanu, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Chanu, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Chanu, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Chanu, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Chanu, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Chanu, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Chanu, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Chanu, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanu, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanu, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanu, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Chanu, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Chanu, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Chanu, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Chanu, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Chanu, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Chanu, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Chanu, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Chanu, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Chanu, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

#######################################################################################################################
#                                                Female Intellgence                                                   #
#######################################################################################################################
define_module_group HonorificActions, Sama, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sama, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sama, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sama, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sama, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sama, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sama, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sama, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sama, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sama, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sama, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sama, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sama, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sama, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sama, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sama, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sama, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sama, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sama, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sama, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Hikasa, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Hikasa, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Hikasa, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Hikasa, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Hikasa, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Hikasa, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Hikasa, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Hikasa, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasa, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasa, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasa, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Hikasa, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Hikasa, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Hikasa, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Hikasa, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Hikasa, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Hikasa, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Hikasa, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Hikasa, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Hikasa, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Sana, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sana, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sana, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sana, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sana, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sana, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sana, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sana, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sana, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sana, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sana, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sana, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sana, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sana, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sana, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sana, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sana, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sana, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sana, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sana, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Senpa, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Senpa, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Senpa, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Senpa, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Senpa, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Senpa, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Senpa, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Senpa, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpa, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpa, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpa, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Senpa, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Senpa, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Senpa, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Senpa, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Senpa, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Senpa, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Senpa, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Senpa, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Senpa, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Chana, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Chana, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Chana, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Chana, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Chana, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Chana, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Chana, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Chana, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chana, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chana, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chana, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Chana, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Chana, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Chana, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Chana, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Chana, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Chana, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Chana, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Chana, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Chana, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

#######################################################################################################################
#                                               Machine Intellgence                                                   #
#######################################################################################################################
## Honorific Actions
define_module_group HonorificActions, Samos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Samos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Samos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Samos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Samos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Samos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Samos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Samos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Samos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Samos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Samos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Samos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Samos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Samos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Samos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Samos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Samos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Samos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Samos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Samos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Hikasos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Hikasos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Hikasos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Hikasos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Hikasos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Hikasos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Hikasos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Hikasos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Hikasos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Hikasos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Hikasos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Hikasos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Hikasos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Hikasos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Hikasos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Hikasos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Hikasos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Hikasos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Hikasos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Sanos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Sanos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Sanos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Sanos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Sanos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Sanos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Sanos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Sanos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Sanos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Sanos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Sanos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Sanos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Sanos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Sanos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Sanos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Sanos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Sanos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Sanos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Sanos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Senpos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Senpos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Senpos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Senpos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Senpos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Senpos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Senpos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Senpos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Senpos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Senpos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Senpos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Senpos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Senpos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Senpos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Senpos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Senpos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Senpos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Senpos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Senpos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Chanos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Chanos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Chanos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Chanos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Chanos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Chanos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Chanos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Chanos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Chanos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Chanos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Chanos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Chanos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Chanos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Chanos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Chanos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Chanos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Chanos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Chanos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Chanos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Kunos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Kunos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Kunos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Kunos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Kunos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Kunos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Kunos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Kunos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Kunos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Kunos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Kunos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Kunos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Kunos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Kunos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Kunos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Kunos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Kunos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Kunos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Kunos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Kunos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

## Honorific Actions
define_module_group HonorificActions, Tunos, CemotuObjet,         self.fruit(nom_de_fruit), puts nom_de_fruit
define_module_group HonorificActions, Tunos, CemotuObjet,       self.viande(nom_de_viande), puts nom_de_viande
define_module_group HonorificActions, Tunos, CemotuObjet, self.chaussure(nom_de_chaussure), puts nom_de_chaussure

define_module_group HonorificActions, Tunos, CemotuSujet,  self.moi(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet,  self.toi(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet,  self.ils(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet, self.ells(acteur), puts acteur
define_module_group HonorificActions, Tunos, CemotuSujet,  self.noi(acteur), puts acteur

define_module_group HonorificActions, Tunos, NumotuPhrase, self.express(objet, sujet, verbe), "#{objet.downcase}_#{sujet.downcase}_#{verbe.downcase}"
define_module_group HonorificActions, Tunos, NumotuLtype,        self.assert(cemotu, numotu), [ cemotu, numotu ]

define_module_group HonorificActions, Tunos, RankDialogue, self.subterfuge(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.underling(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Tunos, RankDialogue, self.vos(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.osv(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.ovs(clause_one, clause_two), "#{clause_one}, #{clause_two}."
define_module_group HonorificActions, Tunos, RankDialogue, self.sov(clause_one, clause_two), "#{clause_one}, #{clause_two}."

define_module_group HonorificActions, Tunos, ArmouredCockpit,           self.board_wheelchair(agent_name, robot_color), "#{agent_name} boards the chair of the cockpit that is color #{robot_color}."
define_module_group HonorificActions, Tunos, ArmouredCockpit, self.shoot_guillotine_blade(enemy_name, guilotine_color), "#{enemy_name} is shot with the guillotine blade that is colored #{guilotine_color}."
define_module_group HonorificActions, Tunos, ArmouredCockpit,               self.analyze_coordinates(y, z, agent_name), "Agent name is location on Y #{y} and X #{x}"

define_module_group HonorificActions, Tunos, DomesticActivities,                self.deliver_coffee(customer), "Coffee is delivered to #{customer}."
define_module_group HonorificActions, Tunos, DomesticActivities, self.deliver_package(package_name, customer), "#{package_name} delivered to #{customer}."

define_module_group HonorificActions, Tunos, Breaks,  self.drink_coffee(agent_name, coffee_variety, flavor_notes), "#{agent_name} drinks coffee from #{coffee_variety}. The flavor is #{flavor_notes}"
define_module_group HonorificActions, Tunos, Breaks,                         self.eat_food(agent_name, food_name), "#{agent_name} eats #{food_name}."
define_module_group HonorificActions, Tunos, Breaks, self.try_on_shoes(agent_name, footwear_name, footwear_color), "#{agent_name} window shops for #{footwear_name} of color #{footwear_color}."

define_module_group HonorificActions, Tunos, Regions, self.battle(insurgent_name), "Le homme / femme #{insurgent_name} est en le batailles."
define_module_group HonorificActions, Tunos, Regions,   self.guillotine(executee), "Le homme / femme #{executee} avoir ne tete pour le guillotine."

module NibaitoBajongestion
  class ServerPorts
    def self.port(port_number)
      port_number = port_number.to_i

      system("ruby -run -ehttpd . -p #{port_number}")
    end
  end

  class Bajoneuf
    def self.create_repo(repo_name, main_name, branch_directory, update_folder)
      system("mkdir #{repo_name}; cd #{repo_name}; touch #{main_name}; mkdir #{branch_directory}; mkdir #{update_folder}")
    end
  end

  ############################################################################################
  #                                       Main Timeline                                      #
  ############################################################################################
  # This allows the developer to create the first primary directories for their repository.  #
  ############################################################################################
  class CourantAnnuaire
    def self.create_directory(dir_name)
      system("mkdir #{dir_name}; cd #{dir_name}")
    end

    def self.create_file(dir_name, file_name, initial_contents)
      system("cd #{dir_name}; echo #{initial_contents} > #{file_name}")
    end

    def self.create_repo_courant(dir_name, file_name, initial_contents)
      puts "Creating initial directory."
      NibaitoBajongestion::CourantAnnuaire.create_directory(dir_name)

      puts "Creating initial main."
      NibaitoBajongestion::CourantAnnuaire.create_file(dir_name, file_name, initial_contents)
    end
  end

  ############################################################################################
  #                                        Bifurcation                                       #
  ############################################################################################
  # This allows ones to bifurcate branches away from the primary or main branch in order to  #
  # test out new features that are not yet ready to be intigrated.                           #
  ############################################################################################

  class Biferquer
    def self.create_branch(dir_name)
      system("mkdir #{dir_name}; cd #{dir_name}")
    end

    def self.create_initial_main(dir_name, file_name, initial_contents)
      system("cd #{dir_name}; echo #{initial_contents} > #{file_name}")
    end

    def self.create_branch_repo(dir_name, file_name, initial_contents)
      puts "Creating initial directory."
      NibaitoBajongestion::Biferquer.create_branch(dir_name)

      puts "Creating initial main."
      NibaitoBajongestion::Biferquer.create_initial_main(dir_name, file_name, initial_contents)
    end

    def self.copy_branch(branch_file, destination)
      system("cp #{branch_file} #{destination}")
    end

    def self.archive_branch(archive_name, branch_name, update_dir)
      system("tar -czf #{archive_name}.tar.gz #{branch_name}; cp #{archive_name}.tar.gz #{update_dir}")
    end
  end

  ############################################################################################
  #                                      Stigma Intervals                                    #
  ############################################################################################
  # This functions as a way to keep track of bugs and bad code in the form of stigmatic      #
  # timelines, such as if a particular kind of matrice is broken. Fixed stigmas can return   #
  # back to the standard revisions branch.                                                   #
  ############################################################################################
  class Tabuma
    def self.create_timeline(*args)
      timeline_name, dirname, filename, file_content = args

      system("cd taboos; mkdir #{timeline_name}; cd #{timeline_name}; mkdir #{dirname}; cd #{dirname}; echo #{file_content} > #{filename}")
    end

    def self.copy_taboo(taboo_file, destination)
      system("cp #{taboo_file} #{destination}")
    end

    def self.archive_taboo(taboo_name, taboo_branch, taboo_update)
      system("tar -czf #{taboo_name}.tar.gz #{taboo_branch}; cp #{taboo_name}.tar.gz #{update_dir}")
    end
  end

  ############################################################################################
  #                                       Exclusion Rules                                    #
  ############################################################################################
  # These are exclusion rules that allow you to migrate files based on whether the design is #
  # contains some ambiguities ( lack of clarity ), has broken features, or contains some     #
  # some personal information, so you don't self-dossier.                                    #
  ############################################################################################
  class Tabuvagu
    def self.copy_ambiguous(ambiguous_file, destination)
      system("cp #{ambiguous_file} #{destination}")
    end

    def self.check_file(ambiguous_file, destination)
      if ambiguous_file.exists?
        NibaitoBajongestion::Tabuvagu.copy_ambiguous(ambiguous_file, destination)
      else
        puts "Erreur: Cette #{ambiguous_file} avour ne realite pas."
      end
    end
  end

  class Norovagu
    def self.copy_broken_feature(broken_feature, destination)
      system("cp #{broken_feature} #{destination}")
    end

    def self.check_file(broken_feature, destination)
      if broken_feature.exists?
        NibaitoBajongestion::Tabuvagu.copy_broken_feature(broken_feature, destination)
      else
        puts "Erreur: Cette #{broken_feature} avour ne realite pas."
      end
    end
  end

  class Omevague
    def self.copy_dossier(personal_information, destination)
      system("cp #{personal_information} #{destination}")
    end

    def self.check_file(personal_information, destination)
      if personal_information.exists?
        NibaitoBajongestion::Tabuvagu.copy_dossier(personal_information, destination)
      else
        puts "Erreur: Cette #{personal_information} avour ne realite pas."
      end
    end
  end
end

class Globals
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.create_global(file_name, file_content), File.open(file_name, "w") { |f| f.puts file_content }
end

class AwasunuDSL
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.enc(input), print input
  define_method self.enclg(input), puts input

  ## Negation Logic
  define_method self.ne(first_noun, second_noun), AwasunuDSL.enc("Ne #{first_noun} ou #{second_noun}, ")
  define_method self.mais(third_noun), AwasunuDSL.enclg("mais c'est #{third_noun}.")

  ## Contrastif
  define_method      self.cette(noun, color), AwasunuDSL.enc("Cette #{noun} est #{color}. ")
  define_method   self.maisette(noun, color), AwasunuDSL.enc("Maisette #{noun} est #{color}. ")
  define_method self.sinon(noun, c1, c2, c3), AwasunuDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

  ## Basic Grammar
  define_method self.osv(o, s, v), "(osv #{o} #{s} #{v})"
  define_method self.sov(s, o, v), "(sov #{s} #{o} #{v})"
  define_method self.vos(v, o, s), "(vos #{v} #{o} #{s})"

  ## Uncertain Use
  define_method self.vso(v, o, s), "(vso #{v} #{s} #{o})"

  ## Lists
  define_method self.liste(*indices), indices

  ## Specialized Types
  define_method self.pgramo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.ntupeo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.pgrams(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.ntupes(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.pgramv(v, o, s), "(vof #{v}, #{o}, #{s})"
  define_method self.ntupev(v, o, s), "(vof #{v}, #{o}, #{s})"

  ## Matrice
  define_method self.matrice(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  
  ### Selectors
  define_method self.row(a, b, c), [a, b, c].sample
  define_method self.col(a, b, c), [a, b, c].sample
  define_method self.arr(a, b, c), [a, b, c].sample

  ## Liminal Selector
  define_method self.lim(a, b), [a, b].sample

  ## Basic Math
  define_method self.add(fn, sn), AwasunuDSL.enclg(fn + sn)
  define_method self.sub(fn, sn), AwasunuDSL.enclg(fn - sn)
  define_method self.div(fn, sn), AwasunuDSL.enclg(fn / sn)
  define_method self.mul(fn, sn), AwasunuDSL.enclg(fn * sn)
  define_method self.mod(fn, sn), AwasunuDSL.enclg(fn % sn)

  ## Complex Math
  define_method self.expo(fn, sn), AwasunuDSL.enclg(fn ** sn)
  define_method self.gcb(bit_size), AwasunuDSL.enclg(bit_size)
  define_method self.gcc(bit_size, channel_count), AwasunuDSL.enclg((bit_size ** 2) * channel_count)

  ### Convert probability to odds
  define_method self.cvo(probability, from_one), AwasunuDSL.enclg(AwasunuDSL.div(from_one, probability))

  ## Player Mechanics
  define_method self.plure(player, enemy_name), AwasunuDSL.enclg("#{player} has lured #{enemy_name} in their direction.")
  define_method self.pstun(player, enemy_name), AwasunuDSL.enclg("#{player} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(player, enemy_name, location), AwasunuDSL.enclg("#{player} has trapped #{enemy_name} in #{location}.")

  ## Gribatomaton Mechanics
  define_method self.plure(gribatoma, enemy_name), AwasunuDSL.enclg("#{gribatoma} has lured #{enemy_name} in their direction.")
  define_method self.pstun(gribatoma, enemy_name), AwasunuDSL.enclg("#{gribatoma} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(gribatoma, enemy_name, location), AwasunuDSL.enclg("#{gribatoma} has trapped #{enemy_name} in #{location}.")

  ## Enemy Mechanics
  define_method self.plure(enemy_name, player), AwasunuDSL.enclg("#{enemy_name} has lured #{player} in their direction.")
  define_method self.pstun(enemy_name, player), AwasunuDSL.enclg("#{enemy_name} has stunned #{player} temporarily.")
  define_method self.ptrap(enemy_name, player, location), AwasunuDSL.enclg("#{enemy_name} has trapped #{player} in #{location}.")

  #################################################################################
  #                         Japanese Negative Constraints                         #
  #################################################################################
  def self.nai(fact_one, fact_two)
    if fact_one.nil?
      puts "Erreur: Il y n'est un [fact_one]."

      abort
    end

    if fact_one.nil?
      puts "Erreur: Il y n'est un [fact_two]."

      abort
    end

    encrireln("Nai [ #{fact_one} ] anata [ #{fact_two} ], ")

    [fact_one, fact_two]
  end

  def self.shikasa(fact_three)
    if fact_one.nil?
      puts "Erreur: Il y n'est un [fact_three]."

      abort
    end

    encrireln("shikashi #{fact_three}")

    fact_three
  end

  def self.seibetsu(word_class)
    if word_class.nil?
      puts "Erreur: Il y n'est un lexical gender."

      abort
    end

    "#{word_class}"
  end

  def self.ejento(agent_name)
    if agent_name.nil?
      puts "Erreur: Il y n'est un nom de plume."

      abort
    end

    "#{agent_name}"
  end

  def self.keiyoshi(adjective)
    if agent_name.nil?
      puts "Erreur: Il y n'est un adjective."

      abort
    end

    "#{adjective}"
  end

  def self.shudai(subject)
    if agent_name.nil?
      puts "Erreur: Il y n'est un sujet."

      abort
    end

    "#{subject}"
  end

  def self.doshi(action)
    if agent_name.nil?
      puts "Erreur: Il y n'est un verb."

      abort
    end

    "#{action}"
  end

  def self.fukishi(adverb)
    if agent_name.nil?
      puts "Erreur: Il y n'est un verb qualifier."

      abort
    end

    "#{adverb}"
  end

  #################################################################################
  #                             Japanese Ternary Labels                           #
  #################################################################################
  ## Japanese Contrastive
  def self.sore(a, b)
    if a.nil?
      puts "Erreur: Il y n'est un [A]."

      abort
    end

    if b.nil?
      puts "Erreur: Il y n'est un [B]."

      abort
    end

    "Sora wa #{a} #{b}"
  
    sore = [ a, b ]
  
    File.open("data/japanese/positive/sore_a.txt", "a") { |f|
      f.puts sore[0]
    }

    File.open("data/japanese/positive/sore_b.txt", "a") { |f|
      f.puts sore[1]
    }
  end

  def self.shikashi(a, b)
    if a.nil?
      puts "Erreur: Il y n'est un [A]."

      abort
    end

    if b.nil?
      puts "Erreur: Il y n'est un [B]."

      abort
    end

    "Shikashi wa #{a} #{b}"
  
    shikashi = [ a, b ]
  end

  def self.matawa(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y n'est un [A]."

      abort
    end

    if b.nil?
      puts "Erreur: Il y n'est un [B]."

      abort
    end

    if c.nil?
      puts "Erreur: Il y n'est un [C]."

      abort
    end

    if d.nil?
      puts "Erreur: Il y n'est un [D]."

      abort
    end

    "Matawa sora #{a} ni wa #{b} naishi #{c}, shikashi wa #{c}."

    matawa_nest = [ b, c ]
    matawa_est  = d
  end

  ## Hanten-Ronri
  def self.nisore(a, b)
    if a.nil?
      puts "Erreur: Il y n'est un [A]."

      abort
    end

    if b.nil?
      puts "Erreur: Il y n'est un [B]."

      abort
    end

    "Sono gyaku sora wa #{a} #{b}"
  
    nisore = [ a, b ]
  end

  def self.nishikashi(a, b)
    if a.nil?
      puts "Erreur: Il y n'est un [A]."

      abort
    end

    if b.nil?
      puts "Erreur: Il y n'est un [B]."

      abort
    end

    "Sono gyaku shikashi wa #{a} #{b}."

    nishikashi = [ a, b ]
  end

  def self.nimatawa(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y n'est un [A]."

      abort
    end

    if b.nil?
      puts "Erreur: Il y n'est un [B]."

      abort
    end

    if c.nil?
      puts "Erreur: Il y n'est un [C]."

      abort
    end

    if d.nil?
      puts "Erreur: Il y n'est un [D]."

      abort
    end

    "Sono gyaku matawa sora #{a} wa #{b} naishi #{c}, shikashi wa #{d}"

    nimatawa_nest = [ b, c ]
    nimatawa_est  = d
  end
end

module VOL
  class FrancaisVerbs
    ################################################################################################
    #                                        French Actions                                        #
    ################################################################################################
    def self.mange(a, b)
      if a.nil?
        puts "Erreur: Il y n'est un [A]."

        abort
      end

      if b.nil?
        puts "Erreur: Il y n'est un [B]."

        abort
      end

      puts "Mange un #{a} en #{b}."
    end

    def self.coupe(a, b)
      if a.nil?
        puts "Erreur: Il y n'est un [A]."

        abort
      end

      if b.nil?
        puts "Erreur: Il y n'est un [B]."

        abort
      end

      puts "Coupe un #{a} en #{b}."
    end

    def self.cuicre(a, b)
      if a.nil?
        puts "Erreur: Il y n'est un [A]."

        abort
      end

      if b.nil?
        puts "Erreur: Il y n'est un [B]."

        abort
      end

      puts "Cuicre un #{a} en #{b}."
    end

    def self.baguette(a, b)
      if a.nil?
        puts "Erreur: Il y n'est un [A]."

        abort
      end

      if b.nil?
        puts "Erreur: Il y n'est un [B]."

        abort
      end

      puts "Baguette un #{a} en #{b}."
    end

    def self.guillotine(verb, subject)
      if a.nil?
        puts "Erreur: Il y n'est un [A]."

        abort
      end

      if b.nil?
        puts "Erreur: Il y n'est un [B]."

        abort
      end

      puts "Guillotine #{verb} #{subject}."
    end

    def self.ax_head(verb, subject)
      if a.nil?
        puts "Erreur: Il y n'est un [A]."

        abort
      end

      if b.nil?
        puts "Erreur: Il y n'est un [B]."

        abort
      end

      puts "Tete Du Crescent #{verb} #{subject}."
    end

    def self.roboparle(verb, subject)
      if a.nil?
        puts "Erreur: Il y n'est un [A]."

        abort
      end

      if b.nil?
        puts "Erreur: Il y n'est un [B]."

        abort
      end

      puts "Le robo #{verb} #{subject}."
    end
  end
end

module TernaryLogic
  #################################################################################
  #                               Japanese Ternary Logic                          #
  #################################################################################
  class Japanais
    def self.soflo(assertion, upper_boundary)    
      if assertion.nil?
        puts "Erreur: Il y n'est un assertion."

        abort
      end

      if upper_boundary.nil?
        puts "Erreur: Il y n'est un upper boundary."

        abort
      end

      bot_name = %Q(BIANCA)

      sore_kosan = Proc.new { | x, interval |
        x > interval ? %Q(#{bot_name}: #{x} has crossed the upper boundary.) : %Q(#{bot_name}: #{x} has not crossed the upper boundary.)
      }

      puts sore_kosan.call(assertion, upper_boundary)
    end

    ## Shikashi float
    def self.shiflo(assertion, lower_boundary)
      if assertion.nil?
        puts "Erreur: Il y n'est un assertion."

        abort
      end

      if lower_boundary.nil?
        puts "Erreur: Il y n'est un lower boundary."

        abort
      end

      bot_name = %Q(BIANCA)

      shikashi_kosan = Proc.new { | x, interval |
        x < interval ? %Q(#{bot_name}: #{x} has crossed the limit below the lower boundary.) : %Q(#{bot_name}: #{x} has not crossed the limit below the lower boundary.)
      }

      puts shikashi_kosan.call(assertion, lower_boundary)
    end

    ## Matawa float
    def self.maflo(assertion, upper_boundary, lower_boundary)
      if assertion.nil?
        puts "Erreur: Il y n'est un assertion."

        abort
      end

      if upper_boundary.nil?
        puts "Erreur: Il y n'est un upper_boundary."

        abort
      end

      if lower_boundary.nil?
        puts "Erreur: Il y n'est un lower boundary."

        abort
      end

      bot_name = %Q(BIANCA)

      matawa_kosan = Proc.new { | x, first_interval, second_interval |
        x > first_interval && x < second_interval ? %Q(#{bot_name}: #{x} is floating between boundary conditions #{first_interval} and #{second_interval}.) : %Q(#{bot_name}: #{x} is not floating between boundary conditions #{first_interval} and #{second_interval}.)
      }

      puts matawa_kosan.call(assertion, upper_boundary, lower_boundary)
    end
  end

  #################################################################################
  #                                French Ternary Logic                           #
  #################################################################################
  class Francais
    def self.cint(assertion, upper_boundary)
      if assertion.nil?
        puts "Erreur: Il y n'est un assertion."

        abort
      end

      if upper_boundary.nil?
        puts "Erreur: Il y n'est un upper boundary."

        abort
      end

      bot_name = %Q(BIANCA)

      cette_nombre = Proc.new { | x, interval |
        x > interval ? %Q(#{bot_name}: #{x} has crossed the upper boundary.) : %Q(#{bot_name}: #{x} has not crossed the upper boundary.)
      }

      puts cette_nombre.call(assertion, upper_boundary)
    end

    def self.mint(assertion, lower_boundary)
      if assertion.nil?
        puts "Erreur: Il y n'est un assertion."

        abort
      end

      if lower_boundary.nil?
        puts "Erreur: Il y n'est un lower boundary."

        abort
      end

      bot_name = %Q(BIANCA)

      maisette_nombre = Proc.new { | x, interval |
        x < interval ? %Q(#{bot_name}: #{x} has crossed the limit below the lower boundary.) : %Q(#{bot_name}: #{x} has not crossed the limit below the lower boundary.)
      }

      puts maisette_nombre.call(assertion, lower_boundary)
    end

    def self.sint(assertion, lower_boundary, upper_boundary)
      if assertion.nil?
        puts "Erreur: Il y n'est un assertion."

        abort
      end

      if upper_boundary.nil?
        puts "Erreur: Il y n'est un upper_boundary."

        abort
      end

      if lower_boundary.nil?
        puts "Erreur: Il y n'est un lower boundary."

        abort
      end

      bot_name = %Q(BIANCA)

      sinon_nombre = Proc.new { | x, first_interval, second_interval |
        x > first_interval && x < second_interval ? %Q(#{bot_name}: #{x} is floating between boundary conditions #{first_interval} and #{second_interval}.) : %Q(#{bot_name}: #{x} is not floating between boundary conditions #{first_interval} and #{second_interval}.)
      }

      puts sinon_nombre.call(assertion, lower_boundary, upper_boundary)
    end
  end
end

module Obelisk
  module CosmicPatterns
    class LunarCalender
      ## Lunar Phases
      def self.new_moon(plev, elev)
        player_sanity = 10 * plev
        player_hp     = 10 * plev
        player_atk    =  2 * plev
        player_heal   =  2 * plev

        enemy_sanity =  2 * elev
        enemy_hp     =  2 * elev
        enemy_atk    = 10 * elev # player gets 5 damage when factoring in healing rate.

        lunar_phase = "Le phase lunaire es Nouvelle Luna."
    
        lunar_phase
      end

      def self.waxing_crescent(plev, elev)
        player_sanity = 9 * plev
        player_hp     = 9 * plev
        player_atk    = 2 * plev
        player_heal   = 2 * plev

        enemy_sanity = 4 * elev
        enemy_hp     = 4 * elev
        enemy_atk    = 8 * elev

        lunar_phase = "Le phase lunaire es Croissant A La Cire."
  
        lunar_phase
      end

      def self.first_quarter(plev, elev)
        player_sanity = 7 * plev
        player_hp     = 7 * plev
        player_atk    = 2 * plev
        player_heal   = 2 * plev

        enemy_sanity = 6 * elev
        enemy_hp     = 6 * elev
        enemy_atk    = 6 * elev

        lunar_phase = "Le phase lunaire es Premier Trimestre."

        lunar_phase
      end

      def self.waxing_gibbous(plev, elev)
        player_sanity = 6 * plev
        player_hp     = 6 * plev
        player_atk    = 2 * plev
        player_heal   = 2 * plev

        enemy_sanity  = 8 * elev
        enemy_hp      = 8 * elev
        enemy_atk     = 4 * elev

        lunar_phase = "Le phase lunaire es Cire De Gibbous."

        lunar_phase
      end

      def self.full_moon(plev, elev)
        player_sanity = 4 * plev
        player_hp     = 4 * plev
        player_atk    = 2 * plev
        player_heal   = 2 * plev

        enemy_sanity = 10 * elev
        enemy_hp     = 10 * elev
        enemy_atk    =  2 * elev

        lunar_phase = "Le phase lunaire es Pleine Lune."

        lunar_phase
      end

      def self.waning_gibbous(plev, elev)
        player_sanity = 6 * plev
        player_hp     = 6 * plev
        player_atk    = 2 * plev
        player_heal   = 2 * plev

        enemy_sanity = 8 * elev
        enemy_hp     = 8 * elev
        enemy_atk    = 4 * elev

        lunar_phase = "Le phase lunaire es Evetement Gibbous."

        lunar_phase
      end

      def self.last_quarter(plev, elev)
        player_sanity = 7 * plev
        player_hp     = 7 * plev
        player_atk    = 2 * plev
        player_heal   = 2 * plev

        enemy_sanity = 4 * elev
        enemy_hp     = 4 * elev
        enemy_atk    = 6 * elev

        lunar_phase = "Le phase lunaire es Dernier trimestre."

        lunar_phase
      end

      def self.waning_crescent(plev, elev)
        player_sanity = 8 * plev
        player_hp     = 8 * plev
        player_atk    = 2 * plev
        player_heal   = 2 * plev

        enemy_sanity = 2 * elev
        enemy_hp     = 2 * elev
        enemy_atk    = 8 * elev

        lunar_phase = "Le phase lunaire es Aurfeur."

        lunar_phase
      end

      def self.lunar_cycle(current_phase, player_level, enemy_level)
        lunar_phases = [0, 1, 2, 3, 4, 5, 6, 7]

        # The current lunar phase mod 7
        current_phase  = current_phase % 7

        if    current_phase == lunar_phases[0]
          Obelisk::CosmicPatterns::LunarCalender.new_moon(player_level, enemy_level)
        elsif current_phase == lunar_phases[1]
          Obelisk::CosmicPatterns::LunarCalender.waxing_crescent(player_level, enemy_level)
        elsif current_phase == lunar_phases[2]
          Obelisk::CosmicPatterns::LunarCalender.first_quarter(player_level, enemy_level)
        elsif current_phase == lunar_phases[3]
          Obelisk::CosmicPatterns::LunarCalender.waxing_gibbous(player_level, enemy_level)
        elsif current_phase == lunar_phases[4]
          Obelisk::CosmicPatterns::LunarCalender.full_moon(player_level, enemy_level)
        elsif current_phase == lunar_phases[5]
          Obelisk::CosmicPatterns::LunarCalender.waning_gibbous(player_level, enemy_level)
        elsif current_phase == lunar_phases[6]
          Obelisk::CosmicPatterns::LunarCalender.last_quarter(player_level, enemy_level)
        elsif current_phase == lunar_phases[7]
          Obelisk::CosmicPatterns::LunarCalender.waning_crescent(player_level, enemy_level)
        end

        sleep 2.seconds
      end
    end
  end

  module Nehangyaku
    class TempleMeasurement
      def self.yonagumi(current_year, specific_event)
        age_of_yonagumi = 11000.0
  
        age_percent = age_of_yonagumi - current_year
  
        %Q( For a point of comparison: Yonagumi is #{age_percent} years old as of #{current_year}.)

        Obelisk::DataRecycling.obelisk(%Q(For a point of comparison: Yonagumi is #{age_percent} years old as of #{current_year}.))
        Obelisk::DataRecycling.scatter_ashes
      end

      def self.age_comparison(current_year, age_historical, specific_event)
        years_ago = current_year - age_historical
  
        print %Q(The current year is #{current_year}, #{specific_event} is #{years_ago} years ago.)
        puts Obelisk::DataRecycling.yonagumi(2026.0, %Q(#{specific_event}))
      
        Obelisk::DataRecycling.obelisk(%Q(The current year is #{current_year}, #{specific_event} is #{years_ago} years ago.))
      end
    end

    class Daemonology
      def self.port_de_entre(value)
        value = value.to_i

        if value == 6660
          puts "Connecting to eternal torment..."

          system("ruby -run -ehttpd . -p #{value}")
        elsif value == 3330
          puts "Connecting to purgatory..."

          system("ruby -run -ehttpd . -p #{value}")
        else
          puts "Il y n'est un papier pour vous. Vous sont en Nehangyaku."
        end
      end
    end

    class Numerologique
      def self.ennemie_trois(en_name)
        puts "Il y est trois de #{en_name}."
      end

      def self.ennemie_six(en_name)
        puts "Il y est six de #{en_name}."
      end

      def self.ennemie_nueve(en_name)
        puts "Il y est nueve de #{en_name}."
      end
    end

    class Worship
      def self.worship_dakupreiste
        god_favor = [
          [["favor",    "favor"], ["favor", "disfavor"]],
          [["disfavor", "favor"], ["disfavor", "favor"]],
        ]

        row_options = [0, 1]
        col_options = [0, 1]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_favor = god_favor[cur_row][cur_col][cur_arr]

        if    current_favor ==    "favor"; StealthDieties::DietyPower.dakupreiste_reward
        elsif current_favor == "disfavor"; StealthDieties::DietyPower.dakupreiste_punish
        end
      end

      def self.worship_mort_naussance
        god_favor = [
          [["favor",    "favor"], ["favor", "disfavor"]],
          [["disfavor", "favor"], ["disfavor", "favor"]],
        ]

        row_options = [0, 1]
        col_options = [0, 1]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_favor = god_favor[cur_row][cur_col][cur_arr]

        if    current_favor ==    "favor"; StealthDieties::DietyPower.mort_naussance_reward
        elsif current_favor == "disfavor"; StealthDieties::DietyPower.mort_naussance_punish
        end
      end

      def self.bourreau_de_karma
        god_favor = [
          [["favor",    "favor"], ["favor", "disfavor"]],
          [["disfavor", "favor"], ["disfavor", "favor"]],
        ]

        row_options = [0, 1]
        col_options = [0, 1]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_favor = god_favor[cur_row][cur_col][cur_arr]

        if    current_favor ==    "favor"; StealthDieties::DietyPower.bourreau_de_karma_reward
        elsif current_favor == "disfavor"; StealthDieties::DietyPower.bourreau_de_karma_punish 
        end
      end

      def self.horyo_de_noir
        god_favor = [
          [["favor",    "favor"], ["favor", "disfavor"]],
          [["disfavor", "favor"], ["disfavor", "favor"]],
        ]

        row_options = [0, 1]
        col_options = [0, 1]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_favor = god_favor[cur_row][cur_col][cur_arr]

        if    current_favor ==    "favor"; StealthDieties::DietyPower.horyo_de_noir_reward
        elsif current_favor == "disfavor"; StealthDieties::DietyPower.horyo_de_noir_punish
        end
      end
    end

    #################################################################################
    #                        Standard Rewards && Punishments                       #
    #################################################################################
    # Standard rewards && punishments that may evntually be replaced by a sanity   #
    # or trust detriment. While sometimes also having a random curse status effect. #
    #################################################################################
    class DietyPower

      # dakupreiste
      def self.dakupreiste_reward
      end

      def self.dakupreiste_punish
        puts "< The dark priest curses you && you turn into a vampire."
      end

      # mort naussance
      def self.mort_naussance_reward
      end

      def self.mort_naussance_punish
        puts "< The karada duplicata curses you to have every baby be stillborn."
      end

      # borreau de karma
      def self.bourreau_de_karma_reward
      end

      def self.bourreau_de_karma_punish
        puts "< The eexecutioner of karma chops your head off."

        puts "GAMEOVER"

        abort
      end

      # horyo_de_noir
      def self.horyo_de_noir_reward
      end

      def self.horyo_de_noir_punish
        puts "< The prisoner in black tries to stab you in the back."
      end
    end

    #################################################################################
    #                    Outside of standard worship sequences                      #
    #################################################################################
    # Sometimes in battles you might have a random status effect from a different   #
    # diety that gives you a distinct drawback that you have to manage.             #
    #################################################################################
    class DietyCurse
      def self.vampire_curse
        puts "The dark preist curses you into becoming a vampire."
      end

      def self.doll_curse
        puts "The haunted doll curses you into becoming a porcelain doll."
      end

      def self.living_purgatory
        puts "The executioner of karma does not give you the release of Saint Peter."
      end

      def self.bleeding_yen
        puts "You lost some yen. You lose yen every turn."
      end

      def self.curse_dice
        #            vampire  doll  purgatory  bleedingy
        # vampire    v,v      v,d   v,p        v,b
        # doll       d,v      d,d   d,p        d,b
        # purgatory  p,v      p,d   p,p        p,b
        # bleedingy  b,v      b,d   b,p        b,b

        curse_effects = [
          [["vampire",      "vampire"], ["vampire",     "doll"], ["vampire",      "purgatory"], ["vampire",      "bleeding yen"]],
          [["doll",         "vampire"], ["doll",        "doll"], ["doll",         "purgatory"], ["doll",         "bleeding yen"]],
          [["purgatory",    "vampire"], ["purgatory",   "doll"], ["purgatory",    "purgatory"], ["purgatory",    "bleeding yen"]],
          [["bleeding yen", "vampire"], ["bleedng yen", "doll"], ["bleeding yen", "purgatory"], ["bleeding yen", "bleeding yen"]],
        ]

        row_options = [0, 1, 2, 3]
        col_options = [0, 1, 2, 3]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_curse = curse_effects[cur_row][cur_col][cur_arr]

        if    current_curse ==      "vampire"; StealthMutations::DietyCurses.vampire_curse
        elsif current_curse ==         "doll"; StealthMutations::DietyCurses.doll_curse
        elsif current_curse ==    "purgatory"; StealthMutations::DietyCurses.living_purgatory
        elsif current_curse == "bleeding yen"; StealthMutations::DietyCurses.bleeding_yen
        else
        end
      end
    end
  end

  module ObeliskUnits
    class UnitRecycling
      ################################################################################################
      #                                Military Rank Specific FE Burials                             #
      ################################################################################################
      # Here the ranks of male officers && grunts is what designs the burial plot where their ashes #
      # remain for eternity.                                                                         #
      ################################################################################################

      ################################################################################################
      #                                Military Rank Specific FE Burials                             #
      ################################################################################################
      # Here the rank of female officers && grunts is what designates the burial plot where their   #
      # ashes remain for eternity.                                                                   #
      ################################################################################################
      def self.obelisk_de_sama
        old_graveyard = File.read_lines("mce/female/sama_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/female/sama_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]

            index = index + 1
          end
        }
      end

      def self.obelisk_de_hikasa
        old_graveyard = File.read_lines("mce/female/hikasa_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/female/hikasa_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_sana
        old_graveyard = File.read_lines("mce/female/sana_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/female/sana_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_senpa
        old_graveyard = File.read_lines("mce/female/senpa_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/female/senpa_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_chana
        old_graveyard = File.read_lines("mce/female/chana_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/female/chana_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_tuna
        old_graveyard = File.read_lines("mce/female/tuna_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/female/tuna_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      ################################################################################################
      #                                Military Rank Specific AI Burials                             #
      ################################################################################################
      # Here the rank of the intelligent machines final battle is what designates the burial plot    #
      # where their ashes remains for eternity.                                                      #
      ################################################################################################
      def self.obelisk_de_samos
        old_graveyard = File.read_lines("mce/ai/samos_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/ai/samos_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_hikasos
        old_graveyard = File.read_lines("mce/ai/hikasos_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/ai/hikasos_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_sanos
        old_graveyard = File.read_lines("mce/ai/sanos_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/ai/sanos_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_senpos
        old_graveyard = File.read_lines("mce/ai/senpos_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/ai/senpos_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_chanos
        old_graveyard = File.read_lines("mce/ai/chanos_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/ai/chanos_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_tunos
        old_graveyard = File.read_lines("mce/ai/tunos_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/ai/tunos_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_de_kunos
        old_graveyard = File.read_lines("mce/ai/kunos_urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/ai/kunos_urn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end
    end
  end
  
  module Maintanence
    class DataRecycling
      #################################################################################################################
      #                                                Memoricimetiere                                                #
      #################################################################################################################
      def self.obelisk(old_data)
        old_graveyard = File.read_lines("mce/urn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/urn.txt", "w") { |f|
          f.puts old_data
 
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_shell(old_data)
        old_graveyard = File.read_lines("mce/surn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/surn.txt", "w") { |f|
          f.puts old_data
      
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      def self.obelisk_script(old_data)
        old_graveyard = File.read_lines("mce/aurn.txt").shuffle
        size_limit    = old_graveyard.size.to_i
        index = 0

        File.open("mce/aurn.txt", "w") { |f|
          f.puts old_data
  
          size_limit.times do
            f.puts old_graveyard[index]
          
            index = index + 1
          end
        }
      end

      ## Group Burial
      def self.three_plot_burial(father, mother, child)
        buried_fathers  = File.read_lines("mce/family/father.txt").shuffle.uniq.sort
        buried_mothers  = File.read_lines("mce/family/mother.txt").shuffle.uniq.sort
        buried_children = File.read_lines("mce/family/child.txt").shuffle.uniq.sort

        File.open("mce/family/father.txt", "w") { |f|
          f.puts father
          f.puts buried_fathers
        }
  
        File.open("mce/family/mother.txt", "w") { |f|
          f.puts mother
          f.puts buried_mothers
        }
  
        File.open("mce/family/child.txt", "w") { |f|
          f.puts child
          f.puts buried_children
        }
      end

      def self.four_plot_burial(father, mother, brother, sister)
        buried_fathers  = File.read_lines("mce/family/father.txt").shuffle.uniq.sort
        buried_mothers  = File.read_lines("mce/family/mother.txt").shuffle.uniq.sort
        buried_brothers = File.read_lines("mce/family/brother.txt").shuffle.uniq.sort
        buried_sisters  = File.read_lines("mce/family/sister.txt").shuffle.uniq.sort

        File.open("mce/family/father.txt", "w") { |f|
          f.puts father
          f.puts buried_fathers
        }
  
        File.open("mce/family/mother.txt", "w") { |f|
          f.puts mother
          f.puts buried_mothers
        }
  
        File.open("mce/family/brother.txt", "w") { |f|
          f.puts brother
          f.puts buried_brothers
        }

        File.open("mce/family/sister.txt", "w") { |f|
          f.puts sister
          f.puts buried_sisters
        }
      end

      def self.scatter_ashes
        old_graveyard = File.read_lines("mce/urn.txt").uniq.sort
        size_limit    = old_graveyard.size.to_i
        index         = 0
  
        size_limit.times do
          puts old_graveyard[index]
  
          index = index + 1
        end
      end

      def self.scatter_shells
        old_graveyard = File.read_lines("mce/surn.txt").uniq.sort
        size_limit    = old_graveyard.size.to_i
        index         = 0
  
        size_limit.times do
          system("#{old_graveyard[index]}")
  
          index = index + 1
        end
      end

      def self.scatter_script(file_limit)
        old_graveyard = File.read_lines("mce/aurn.txt").uniq.sort
        total_lines = old_graveyard.size.to_i
        index = 0

        total_lines.times do
          if index > file_limit
            abort
          else
            current_line = old_graveyard[index].chomp

            repl_script(current_line)

            index = index + 1
          end
        end
      end

      def self.chopstick(deceased_process, archive_name)
        urn      = File.read_lines("mce/urn.txt")
        urn_size = urn.size.to_i

        sampled_index = rand(urn_size)
        select_bone   = urn[sampled_index]

        archive = <<-HISTORICAL
        #{select_bone}
        HISTORICAL

        File.open(archive_name, "a") { |f|
          f.puts archive
        }

        puts "Vous est dormie, oyasumi #{deceased_process} de indice #{sampled_index}."
      end

      def self.scatter_three_ashes
        old_fathers  = File.read_lines(%Q(mce/family/father.txt)).uniq.sort.shuffle
        old_mothers  = File.read_lines(%Q(mce/family/mother.txt)).uniq.sort.shuffle
        old_children = File.read_lines(%Q(mce/family/child.txt)).uniq.sort.shuffle

        size_limit    = old_fathers.size.to_i
        index         = 0
  
        ## Scatters fathers ashes in the wind.
        size_limit.times do
          puts old_fathers[index]
  
          index = index + 1
        end
  
        ## Scatters mothers ashes in the wind
        size_limit    = old_mothers.size.to_i
        index         = 0
  
        size_limit.times do
          puts old_mothers[index]
  
          index = index + 1
        end

        ## Scatters childrens ashes in the wind.
        size_limit    = old_children.size.to_i
        index         = 0
  
        size_limit.times do
          puts old_children[index]
  
          index = index + 1
        end
      end

      def self.scatter_four_ashes
        old_fathers  = File.read_lines(%Q(mce/family/father.txt)).uniq.sort.shuffle
        old_mothers  = File.read_lines(%Q(mce/family/mother.txt)).uniq.sort.shuffle
        old_brothers = File.read_lines(%Q(mce/family/brother.txt)).uniq.sort
        old_sister   = File.read_lines(%Q(mce/family/sister.txt)).uniq.sort

        size_limit    = old_fathers.size.to_i
        index         = 0
  
        ## Scatters fathers ashes in the wind.
        size_limit.times do
          puts old_fathers[index]
  
          index = index + 1
        end
  
        ## Scatters mothers ashes in the wind
        size_limit    = old_mothers.size.to_i
        index         = 0
  
        size_limit.times do
          puts old_mothers[index]
  
          index = index + 1
        end

        ## Scatters brothers ashes in the wind.
        size_limit    = old_brothers.size.to_i
        index         = 0
  
        size_limit.times do
          puts old_brothers[index]
  
          index = index + 1
        end

        ## Scatters sisters ashes in the wind.
        size_limit    = old_sister.size.to_i
        index         = 0
  
        size_limit.times do
          puts old_sister[index]
  
          index = index + 1
        end
      end
    end
  end
end

module LegacyMachineLearning
  module NeuroSymbolic
    class BasicML
      #######################################################################################
      #                         Genetic Reinforcement Naive Bayes                           #
      #######################################################################################
      def self.generate_bounded_probability
        assumed_percentage = "0."

        alpha = ["c", "d", "e", "f", "g", "a", "b"]
  
        a = alpha.sample
        b = alpha.sample
        c = alpha.sample
        d = alpha.sample
        e = alpha.sample
        f = alpha.sample
        g = alpha.sample
  
        "#{assumed_percentage}#{c}#{d}#{e}#{f}#{g}#{a}#{b}"
      end

      def self.convert_to_piano_to_percent(fake_percent)
        # if number is 0.eaaaaf, convert to real percent
        real_percent = fake_percent.tr ".cdefgab", ".0123456"
        real_percent = real_percent.to_f

        real_percent
      end

      def self.slogprob(lowest_probability, highest_probability)
        logarithm = lowest_probability / highest_probability
  
        logarithm
      end

      def self.get_statistics(a1, a2, b1, b2, c1, c2)
        a = [ a1, a2 ]
        b = [ b1, b2 ]
        c = [ c1, c2 ]

        matrix = [[
          [[a[0], a[0]], [a[0], b[0]], [a[0], c[0]]],
          [[b[0], a[0]], [b[0], b[0]], [b[0], c[0]]],
          [[c[0], a[0]], [c[0], b[0]], [c[0], c[0]]],
        ], [
          [[a[1], a[1]], [a[1], b[1]], [a[1], c[1]]],
          [[b[1], a[1]], [b[1], b[1]], [b[1], c[1]]],
          [[c[1], a[1]], [c[1], b[1]], [c[1], c[1]]],
        ], [
          [[0.50, 0.50], [0.50, 0.50], [0.50, 0.50]],
          [[0.50, 0.50], [0.50, 0.50], [0.50, 0.50]],
          [[0.50, 0.50], [0.50, 0.50], [0.50, 0.50]],
        ]]

        label_type       = matrix[0]
        definition_type  = matrix[1]
        probability_type = matrix[2]
  
        row_probability = 0.33
        col_probability = 0.33
  
        graph_selection = row_probability * col_probability

        row_options = [0, 1, 2]
        col_options = [0, 1, 2]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample
  
        current_label       = label_type[cur_row][cur_col][cur_arr]
        current_definition  = definition_type[cur_row][cur_col][cur_arr]
  
        base_probability = probability_type[cur_row][cur_col][cur_arr].to_i
  
        current_probability = base_probability + graph_selection
  
        current_probability = current_probability + current_probability
        current_information = "#{current_label} #{current_definition}"
  
        puts "[ #{current_label} #{current_definition} ]"
  
        #File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
        #File.write("data/statistics/label/current_information.txt",       current_information)

        File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
        File.write("data/statistics/label/current_information.txt",            current_information)
        File.write("data/statistics/description/current_description.txt",      current_definition)
        File.write("data/statistics/symbol/current_label.txt",                 current_label)
      end

      def self.gain
        current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
        current_information = File.read("data/statistics/label/current_information.txt")

        if current_probability > 0.999999999999999999
          current_probability = 0.9 / current_probability
        end
  
        case current_probability
        when 0.003921569000000000..0.287225000000000000
          "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
        when 0.287225000000000001..0.522225000000000000
          "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
        when 0.522225000000000001..0.756112500000000000
          "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
        when 0.756112500000000001..0.999999999999999999
          "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

        else
          "The probability is either to low or to large, so I cant determine exactly."
        end
  
        current_probability    = current_probability + 0.15
  
        File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
        File.write("data/statistics/label/current_information.txt",       current_information)
      end

      def self.loss
        current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
        current_information = File.read("data/statistics/label/current_information.txt")

        if current_probability > 0.999999999999999999
          current_probability = 0.9 / current_probability
        end
  
        case current_probability
        when 0.003921569000000000..0.287225000000000000
          "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
        when 0.287225000000000001..0.522225000000000000
          "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
        when 0.522225000000000001..0.756112500000000000
          "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
        when 0.756112500000000001..0.999999999999999999
          "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

        else
          "The probability is either to low or to large, so I cant determine exactly."
        end
  
        current_probability    = current_probability * 0.95
  
        File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
        File.write("data/statistics/label/current_information.txt",       current_information)
      end

      def self.dynamic_reward_allocation
        l1_reasses = "level one reasses"
        l2_reasses = "level two reasses"
        l3_reasses = "level tre reasses"
        l4_reasses = "level fro reasses"

        reward_model = [
          [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
           [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
           [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
           [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
          [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
           [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
           [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
           [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
          [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
           [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
           [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
           [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
          [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
           [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
           [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
           [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
        ]

        row_options = [0, 1, 2, 3]
        col_options = [0, 1, 2, 3]
        arr_options = [0, 1, 2, 3]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

        if    current_reward_structure == l1_reasses;            Obelisk::NeuroSymbolic::BasicML.gain
        elsif current_reward_structure == l2_reasses; 2.times do Obelisk::NeuroSymbolic::BasicML.gain end
        elsif current_reward_structure == l3_reasses; 3.times do Obelisk::NeuroSymbolic::BasicML.gain end
        elsif current_reward_structure == l4_reasses; 4.times do Obelisk::NeuroSymbolic::BasicML.gain end
        else
          Obelisk::NeuroSymbolic::BasicML.gain
        end
      end

      def self.dynamic_guillotine_allocation
        l1_reasses = "level one reasses"
        l2_reasses = "level two reasses"
        l3_reasses = "level tre reasses"
        l4_reasses = "level fro reasses"

        reward_model = [
          [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
           [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
           [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
           [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
          [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
           [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
           [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
           [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
          [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
           [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
           [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
           [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
          [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
           [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
           [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
           [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
        ]

        row_options = [0, 1, 2, 3]
        col_options = [0, 1, 2, 3]
        arr_options = [0, 1, 2, 3]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

        if    current_reward_structure == l1_reasses; Obelisk::NeuroSymbolic::BasicML.loss
        elsif current_reward_structure == l2_reasses; 2.times do Obelisk::NeuroSymbolic::BasicML.loss end
        elsif current_reward_structure == l3_reasses; 3.times do Obelisk::NeuroSymbolic::BasicML.loss end
        elsif current_reward_structure == l4_reasses; 4.times do Obelisk::NeuroSymbolic::BasicML.loss end
        else
          Obelisk::NeuroSymbolic::BasicML.loss
        end
      end

      def self.dynamic_mode_switcher
        modes = [
          [["deposit", "deposit"], ["deposit", "extract"]],
          [["extract", "deposit"], ["extract", "extract"]],
        ]
  
        row_options = [0, 1]
        col_options = [0, 1]
        arr_options = [0, 1]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        current_mode = modes[cur_row][cur_col][cur_arr]

        if    current_mode == "deposit"; Obelisk::NeuroSymbolic::BasicML.dynamic_reward_allocation
        elsif current_mode == "extract"; Obelisk::NeuroSymbolic::BasicML.dynamic_guillotine_allocation
        else
          Obelisk::NeuroSymbolic::BasicML.dynamic_guillotine_allocation
        end
      end

      def self.get_edge_cases(a1, a2, b1, b2, c1, c2, d1, d2, e1, e2, f1, f2)
        a = [ a1, a2 ]
        b = [ b1, b2 ]
        c = [ c1, c2 ]
        d = [ d1, d2 ]
        e = [ e1, e2 ]
        f = [ f1, f2 ]

        edges_cases = [[
          [ a[0], e[0], b[0], d[0], f[0], c[0] ],
          [ e[0], b[0], d[0], f[0], c[0], a[0] ],
          [ b[0], d[0], f[0], c[0], a[0], e[0] ],
          [ d[0], f[0], c[0], a[0], e[0], b[0] ],
          [ f[0], c[0], a[0], b[0], d[0], e[0] ],
          [ c[0], a[0], e[0], b[0], d[0], f[0] ],
        ], [
          [ a[1], e[1], b[1], d[1], f[1], c[1] ],
          [ e[1], b[1], d[1], f[1], c[1], a[1] ],
          [ b[1], d[1], f[1], c[1], a[1], e[1] ],
          [ d[1], f[1], c[1], a[1], e[1], b[1] ],
          [ f[1], c[1], a[1], b[1], d[1], e[1] ],
          [ c[1], a[1], e[1], b[1], d[1], f[1] ],
        ]]
  
        symbols      = edges_cases[0]
        descriptions = edges_cases[1]

        row_options = [0, 1, 2, 3, 4, 5]
        col_options = [0, 1, 2, 3, 4, 5]
  
        cur_row = row_options.sample
        cur_col = col_options.sample
  
        first_symbol      = symbols[cur_row][cur_col] #[cur_arr]
        first_description = descriptions[cur_row][cur_col] #[cur_arr]

        cur_row = row_options.sample
        cur_col = col_options.sample
  
        second_symbol      = symbols[cur_row][cur_col] #[cur_arr]
        second_description = descriptions[cur_row][cur_col] #[cur_arr]

        cur_row = row_options.sample
        cur_col = col_options.sample
  
        third_symbol      = symbols[cur_row][cur_col] #[cur_arr]
        third_description = descriptions[cur_row][cur_col] #[cur_arr]
  
        2.times do
          Obelisk::NeuroSymbolic::BasicML.get_statistics(first_symbol,  first_description,
                                                         second_symbol, second_description,
                                                         third_symbol,  third_description)
                   
          Obelisk::NeuroSymbolic::BasicML.dynamic_mode_switcher
        end
      end

      def self.hyper_statistics(a1, a2, b1, b2, c1, c2)
        a = [ a1, a2 ]
        b = [ b1, b2 ]
        c = [ c1, c2 ]
  
        d = Obelisk::NeuroSymbolic::BasicML.convert_to_piano_to_percent(generate_bounded_probability)

        matrix = [[
          [[[a[0], c[0]],
            [a[0], a[0]],
            [a[0], a[0]]],
     
           [[a[0], b[0]],
            [a[0], a[0]],
            [b[0], a[0]]],

           [[a[0], a[0]],
            [a[0], a[0]],
            [c[0], a[0]]]],

          [[[b[0], c[0]],
            [b[0], b[0]],
            [a[0], b[0]]],
    
           [[b[0], b[0]],
            [b[0], b[0]],
            [b[0], b[0]]],
    
           [[b[0], a[0]],
            [b[0], b[0]],
            [c[0], b[0]]]],

          [[[c[0], c[0]],
            [c[0], c[0]],
            [a[0], c[0]]],
    
           [[c[0], b[0]],
            [c[0], c[0]],
            [b[0], c[0]]],
    
           [[c[0], a[0]],
            [c[0], c[0]],
            [c[0], c[0]]]],
        ], [
          [[[a[1], c[1]],
            [a[1], a[1]],
            [a[1], a[1]]],
     
           [[a[1], b[1]],
            [a[1], a[1]],
            [b[1], a[1]]],
     
           [[a[1], a[1]],
            [a[1], a[1]],
            [c[1], a[1]]]],
     
          [[[b[1], c[1]],
            [b[1], b[1]],
            [a[1], b[1]]],
    
           [[b[1], b[1]],
            [b[1], b[1]],
            [b[1], b[1]]],
    
           [[b[1], a[1]],
            [b[1], b[1]],
            [c[1], b[1]]]],

          [[[c[1], c[1]],
            [c[1], c[1]],
            [a[1], c[1]]],
    
           [[c[1], b[1]],
            [c[1], c[1]],
            [b[1], c[1]]],
    
           [[c[1], a[1]],
            [c[1], c[1]],
            [c[1], c[1]]]],
        ]]
  
        symbols               = matrix[0]
        descriptions          = matrix[1]

        mrow = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
        mcol = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
        marr = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
        msub =     [ -1, -2 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32

        row_options = [0, 1, 2]
        col_options = [0, 1, 2]
        arr_options = [0, 1, 2]
        sub_options = [0, 1]

        cur_row = row_options[mrow]
        cur_col = col_options[mcol]
        cur_arr = arr_options[msub]
        cur_sub = sub_options[msub]
  
        current_probability = 0.33 * 0.33 * 0.33 * 0.25
        current_label       = symbols[cur_row][cur_col][cur_arr][cur_sub]
        current_description = descriptions[cur_row][cur_col][cur_arr][cur_sub]
        current_information = %Q("#{current_label}", "#{current_description}")
  
        File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
        File.write("data/statistics/label/current_information.txt",            current_information)
        File.write("data/statistics/description/current_description.txt",      current_description)
        File.write("data/statistics/symbol/current_label.txt",                 current_label)
      end

      def self.hyper_statistics(a1, a2, b1, b2, c1, c2)
        a = [ a1, a2 ]
        b = [ b1, b2 ]
        c = [ c1, c2 ]
  
        d = Obelisk::NeuroSymbolic::BasicML.convert_to_piano_to_percent(generate_bounded_probability)

        matrix = [[
          [[[a[0], c[0]],
            [a[0], a[0]],
            [a[0], a[0]]],
     
           [[a[0], b[0]],
            [a[0], a[0]],
            [b[0], a[0]]],

           [[a[0], a[0]],
            [a[0], a[0]],
            [c[0], a[0]]]],

          [[[b[0], c[0]],
            [b[0], b[0]],
            [a[0], b[0]]],
    
           [[b[0], b[0]],
            [b[0], b[0]],
            [b[0], b[0]]],
    
           [[b[0], a[0]],
            [b[0], b[0]],
            [c[0], b[0]]]],

          [[[c[0], c[0]],
            [c[0], c[0]],
            [a[0], c[0]]],
    
           [[c[0], b[0]],
            [c[0], c[0]],
            [b[0], c[0]]],
    
           [[c[0], a[0]],
            [c[0], c[0]],
            [c[0], c[0]]]],
        ], [
          [[[a[1], c[1]],
            [a[1], a[1]],
            [a[1], a[1]]],
     
           [[a[1], b[1]],
            [a[1], a[1]],
            [b[1], a[1]]],
     
           [[a[1], a[1]],
            [a[1], a[1]],
            [c[1], a[1]]]],
     
          [[[b[1], c[1]],
            [b[1], b[1]],
            [a[1], b[1]]],
    
           [[b[1], b[1]],
            [b[1], b[1]],
            [b[1], b[1]]],
    
           [[b[1], a[1]],
            [b[1], b[1]],
            [c[1], b[1]]]],

          [[[c[1], c[1]],
            [c[1], c[1]],
            [a[1], c[1]]],
    
           [[c[1], b[1]],
            [c[1], c[1]],
            [b[1], c[1]]],
    
           [[c[1], a[1]],
            [c[1], c[1]],
            [c[1], c[1]]]],
        ]]
  
        symbols               = matrix[0]
        descriptions          = matrix[1]

        mrow = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
        mcol = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
        marr = [ -1, -2, -3 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32
        msub =     [ -1, -2 ].sample #[cur_row][cur_col][cur_arr][cur_sub] # for Int32

        row_options = [0, 1, 2]
        col_options = [0, 1, 2]
        arr_options = [0, 1, 2]
        sub_options = [0, 1]

        cur_row = row_options[mrow]
        cur_col = col_options[mcol]
        cur_arr = arr_options[msub]
        cur_sub = sub_options[msub]
  
        current_probability = -0.33 * -0.33 * -0.33 * -0.25
        current_label       = symbols[cur_row][cur_col][cur_arr][cur_sub]
        current_description = descriptions[cur_row][cur_col][cur_arr][cur_sub]
        current_information = %Q("#{current_label}", "#{current_description}")
  
        File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
        File.write("data/statistics/label/current_information.txt",            current_information)
        File.write("data/statistics/description/current_description.txt",      current_description)
        File.write("data/statistics/symbol/current_label.txt",                 current_label)
      end
    end
  end
end

module Nomere
  class FirstGeneration
    # Create affichage tete haute
    def cath(symbol, description)
      probabilities = [
        [[0.125, 0.125, 0.125],
         [0.125, 0.125, 0.375],
         [0.125, 0.125, 0.600]],

        [[0.375, 0.375, 0.125],
         [0.375, 0.375, 0.375],
         [0.375, 0.375, 0.600]],

        [[0.600, 0.600, 0.125],
         [0.600, 0.600, 0.375],
         [0.600, 0.600, 0.600]],
      ]

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_otpions.sample

      current_probability = probabilities[cur_row][cur_col][cur_arr]

      [symbol, description, current_probability]
    end

    ## This drastically alters the machine learning implementation so that it can be used in the bytecode interpreter.
    def self.bytepre(a1, a2, b1, b2, c1, c2)
      ## Labels
      labels = matrice(a1, b1, c1)

      ## Descriptions
      descriptions = matrice(a2, b2, c2)

      ## Probabilities
      probabilities = matrice(-0.999, -0.125, 0.999)

      lr = [-0.999, -0.874, -0.449, -0.2245, -0.125, 0.125, 0.2245, 0.449, 0.874, 0.999].sample

      nrow = selector(-1, -2, -3)
      ncol = selector(-1, -2, -3)
      narr = selector(-1, -2, -3)

      nlim = lselector(-1, -2)

      row = [0, 1, 2]
      col = [0, 1, 2]
      arr = [0, 1, 2]

      lim = [0, 1]

      active_row = row[nrow]
      active_col = col[ncol]
      active_arr = arr[narr]
      active_lim = lim[nlim]

      current_label        = labels[active_row][active_col][active_arr][active_lim]
      current_descriptions = descriptions[active_row][active_col][active_arr][active_lim]
      current_probability  = probabilities[active_row][active_col][active_arr][active_lim] * lr

      current_information  = "[#{current_label}, #{current_descriptions}]"

      print "#{current_information} #{current_probability}\n"

      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)

      current_information = [current_label, current_descriptions, current_probability]
    end
  end

  class SecondGeneration
    def self.four_way(*args)
      a1, a2, b1, b2,
      c1, c2, d1, d2 = args

      symbols       = MatrixTypes.matrix_four(a1, b1, c1, d1)
      descriptions  = MatrixTypes.matrix_four(a2, b2, c2, d2)

      # Confidence Scores
      probabilities = MatrixTypes.matrix_four(-0.125, -0.3435, -0.562, -0.999)
      offset        = MatrixTypes.matrix_four(-0.125, -0.3435, -0.562, -0.999)

      crow = SelectorTypes.row_selector(0, 1, 2)
      ccol = SelectorTypes.col_selector(0, 1, 2)
      carr = SelectorTypes.row_selector(0, 1, 2)

      # Binary Liminality
      clim = SelectorTypes.lim1_selector(0, 1)

      current_symbol      = symbols[crow][ccol][carr][clim]
      current_description = descriptions[crow][ccol][carr][clim]
      current_probability = (probabilities[crow][ccol][carr][clim] * offset[crow][ccol][carr][clim])
      current_odds        = 1 / probabilities[crow][ccol][carr][clim]

      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)

      random_y = [1, 2, 3, 4, 5, 6, 7]
      random_x = [1, 2, 3, 4, 5, 6, 7]

      current_y = ((random_y.sample + 1) * (1 / current_probability)).round.to_i % 4
      current_x = ((random_x.sample + 1) * (1 / (1-current_probability))).round.to_i % 4

      odds_favor    = 1 / current_probability
      odds_against = 1 / (1-current_probability)

      [current_symbol, current_description.upcase, current_probability, "1 in every #{current_odds}", "Favor: #{odds_favor} Against: #{odds_against}", current_y, current_x]
    end

    def self.five_way(*args)
      a1, a2, b1, b2, c1, c2, d1, d2, e1, e2 = args

      symbols       = MatrixTypes.matrix_five(a1, b1, c1, d1, e1)
      descriptions  = MatrixTypes.matrix_five(a2, b2, c2, d2, e2)

      # Confidence Scores
      probabilities = MatrixTypes.matrix_five(0.125, 0.3435, 0.562, 0.7805, 0.999)
      offset        = MatrixTypes.matrix_five(0.125, 0.3435, 0.562, 0.7805, 0.999)

      crow = SelectorTypes.row_selector(0, 1, 2)
      ccol = SelectorTypes.col_selector(0, 1, 2)
      carr = SelectorTypes.row_selector(0, 1, 2)

      # Binary Liminality
      clim = SelectorTypes.lim2_selector(0, 1, 2)

      current_symbol      = symbols[crow][ccol][carr][clim]
      current_description = descriptions[crow][ccol][carr][clim]
      current_probability = (probabilities[crow][ccol][carr][clim] * offset[crow][ccol][carr][clim])
      current_odds        = 1 / probabilities[crow][ccol][carr][clim]

      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)

      current_y = (5 * current_probability).round.to_i
      current_x = (5 * current_probability).round.to_i

      odds_favor    = 1 / current_probability
      odds_against = 1 / (1-current_probability)

      [current_symbol, current_description.upcase, current_probability, "1 out of #{current_odds}", "Favor: #{odds_favor} Against: #{odds_against}", current_y, current_x]
    end
  end

  class Counterfactuals
    #################################################################################
    #                           Counterfactual Prediction                           #
    #################################################################################
    def self.probability(prob)
      rand(prob)
    end

    def counterfact_selection(*args)
      a1, a2, b1, b2, c1, c2 = args

      a = [a1, a2]
      b = [b1, b2]
      c = [c1, c2]

      counter_factuals = [[
        [[a[0], a[0], a[0]],
         [a[0], a[0], b[0]],
         [a[0], a[0], c[0]]],

        [[b[0], b[0], a[0]],
         [b[0], b[0], b[0]],
         [b[0], b[0], c[0]]],

        [[c[0], c[0], a[0]],
         [c[0], c[0], b[0]],
         [c[0], c[0], c[0]]],
      ], [
        [[a[1], a[1], a[1]],
         [a[1], a[1], b[1]],
         [a[1], a[1], c[1]]],

        [[b[1], b[1], a[1]],
         [b[1], b[1], b[1]],
         [b[1], b[1], c[1]]],

        [[c[1], c[1], a[1]],
         [c[1], c[1], b[1]],
         [c[1], c[1], c[1]]],
      ]]

      cf_symbol      = counter_factuals[0]
      cf_description = counter_factuals[1]

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]

      ## Preselectors
      nrow_options = [-1, -2, -3]
      ncol_options = [-1, -2, -3]
      narr_options = [-1, -2, -3]

      nrow = nrow_options.sample
      ncol = ncol_options.sample
      narr = narr_options.sample

      cur_row = row_options[nrow]
      cur_col = col_options[ncol]
      cur_arr = arr_options[narr]

      predict_symbol      = cf_symbol[cur_row][cur_col][cur_arr]
      predict_description = cf_description[cur_row][cur_col][cur_arr]
      predict_score       = 0.9 * rand(0.99)

      current_information = [predict_symbol, predict_description, predict_score]

      # Predict counterfactual symbol
      File.write("data/statistics/symbol/current_label.txt",                 predict_symbol)

      # Predict counterfactual score
      File.write("data/statistics/probability/current_probability.txt", predict_score)

      # Assign information as counterfactual label
      File.write("data/statistics/label/current_information.txt",            current_information)

      # Create counterfactual description
      File.write("data/statistics/description/current_description.txt",      predict_description)

      [predict_symbol, predict_description, predict_score]
    end
  end

  ###################################################################################################
  #                                  Floor Plan Prediction Algorithm                                #
  ###################################################################################################
  # This is a floor plan prediction algorithm that allows you to predict what tile combination are  #
  # likely to happen when all possible tiles are in superposition of each other. Which can also be  #
  # used in tandem with Ocabesce to imagine new tile combination that get predicted by the baysian  #
  # algorithm                                                                                       #
  #                                                                                                 #
  # The future plan is to have probabilities from this used to create more informed followup        #
  # questions and base player stat progression and regressions on the current floor plan of specifc #
  # vault layout.                                                                                   #
  ###################################################################################################
  class FloorPlanPredictions
    def self.floor_plan_prediction(*args)
      a1, a2, a3, b1, b2, b3, c1, c2, c3 = args

      a = [a1, a2, a3]
      b = [b1, b2, b3]
      c = [c1, c2, c3]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      base_one = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      base_two = MatrixTypes.level_three_negative( 0.125, 0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      base_tre = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

      matrix = [MatrixTypes.level_three_negative(a[0], b[0], c[0]),
                MatrixTypes.level_three_negative(a[1], b[1], c[1]),
                MatrixTypes.level_three_negative(a[2], b[2], c[2])]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      current_y = matrix[0][cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      current_x = matrix[1][cur_row][cur_col][cur_arr][cur_lim]

      cur_row = SelectorTypes.row1(0, 1, 2)
      cur_col = SelectorTypes.col1(0, 1, 2)
      cur_arr = SelectorTypes.arr1(0, 1, 2)
      cur_lim = SelectorTypes.lim1(0, 1)

      current_z = matrix[2][cur_row][cur_col][cur_arr][cur_lim]

      ## Current Information
      current_information = "[#{current_y}][#{current_x}][#{current_z}]"

      current_probability = base_one * base_two * base_tre

      # Predict counterfactual symbol
      File.write("data/statistics/symbol/current_label.txt",                 current_symbol)

      # Predict counterfactual score
      File.write("data/statistics/probability/current_probability.txt", current_probability)

      # Assign information as counterfactual label
      File.write("data/statistics/label/current_information.txt",            current_information)

      # Create counterfactual description
      File.write("data/statistics/description/current_description.txt",      current_description)

      puts [current_symbol, current_description, current_probability]

      [current_x, current_y, current_z]
    end
  end

  class LesMonofides
    def self.monofido(a1, a2, a3, b1, b2, b3,
                      c1, c2, c3, d1, d2, d3,
                      e1, e2, e3, f1, f2, f3,
                      g1, g2, g3, h1, h2, h3,
                      i1, i2, i3, j1, j2, j3,
                      k1, k2, k3, l1, l2, l3,
                      m1, m2, m3, n1, n2, n3,
                      o1, o2, o3, p1, p2, p3,
                      q1, q2, q3, r1, r2, r3,
                      s1, s2, s3, t1, t2, t3)

      matrix = [[
        [[a[0], f[0], i[0], h[0], e[0]],
         [j[0], b[0], g[0], d[0], n[0]],
         [o[0], k[0], c[0], m[0], r[0]],
         [s[0], p[0], l[0], q[0], t[0]]],

        [[s[0], p[0], l[0], q[0], t[0]],
         [a[0], f[0], i[0], h[0], e[0]],
         [j[0], b[0], g[0], d[0], n[0]],
         [o[0], k[0], c[0], m[0], r[0]]],

        [[o[0], k[0], c[0], m[0], r[0]],
         [s[0], p[0], l[0], q[0], t[0]],
         [a[0], f[0], i[0], h[0], e[0]],
         [j[0], b[0], g[0], d[0], n[0]]],

        [[j[0], b[0], g[0], d[0], n[0]],
         [o[0], k[0], c[0], m[0], r[0]],
         [s[0], p[0], l[0], q[0], t[0]],
         [a[0], f[0], i[0], h[0], e[0]]],
      ], [
        [[a[1], f[1], i[1], h[1], e[1]],
         [j[1], b[1], g[1], d[1], n[1]],
         [o[1], k[1], c[1], m[1], r[1]],
         [s[1], p[1], l[1], q[1], t[1]]],

        [[s[1], p[1], l[1], q[1], t[1]],
         [a[1], f[1], i[1], h[1], e[1]],
         [j[1], b[1], g[1], d[1], n[1]],
         [o[1], k[1], c[1], m[1], r[1]]],

        [[o[1], k[1], c[1], m[1], r[1]],
         [s[1], p[1], l[1], q[1], t[1]],
         [a[1], f[1], i[1], h[1], e[1]],
         [j[1], b[1], g[1], d[1], n[1]]],

        [[j[1], b[1], g[1], d[1], n[1]],
         [o[1], k[1], c[1], m[1], r[1]],
         [s[1], p[1], l[1], q[1], t[1]],
         [a[1], f[1], i[1], h[1], e[1]]],
      ], [
        [[a[2], f[2], i[2], h[2], e[2]],
         [j[2], b[2], g[2], d[2], n[2]],
         [o[2], k[2], c[2], m[2], r[2]],
         [s[2], p[2], l[2], q[2], t[2]]],

        [[s[2], p[2], l[2], q[2], t[2]],
         [a[2], f[2], i[2], h[2], e[2]],
         [j[2], b[2], g[2], d[2], n[2]],
         [o[2], k[2], c[2], m[2], r[2]]],

        [[o[2], k[2], c[2], m[2], r[2]],
         [s[2], p[2], l[2], q[2], t[2]],
         [a[2], f[2], i[2], h[2], e[2]],
         [j[2], b[2], g[2], d[2], n[2]]],

        [[j[2], b[2], g[2], d[2], n[2]],
         [o[2], k[2], c[2], m[2], r[2]],
         [s[2], p[2], l[2], q[2], t[2]],
         [a[2], f[2], i[2], h[2], e[2]]],
      ]]

      probabilities = [[
        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],

        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],

        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],

        [[0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05],
         [0.05, 0.05, 0.05, 0.05, 0.05]],
      ]]

      symbols           = matrix[0]
      established_canon = matrix[1]
      counterfactuals   = matrix[2]

      intervals = [-0.8991, -0.8982, -0.79865, -0.6991,
                      -0.5, -0.3750,  -0.1250,  0.1250,
                    0.3750,     0.5,   0.6991, 0.79865,
                    0.8982,  0.8991,  0.89955,  0.9000]

      row_options = [0, 1, 2, 3]
      col_options = [0, 1, 2, 3]
      arr_options = [0, 1, 2, 3, 4]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_interval = intervals.sample

      current_symbol         = symbols[cur_row][cur_col][cur_arr]
      current_canon          = established_canon[cur_row][cur_col][cur_arr]
      current_counterfactual = counterfactuals[cur_row][cur_col][cur_arr]
      current_probability    = probabilities[cur_row][cur_col][cur_arr] * current_interval
    end

    def self.monofido_liminal(a1, a2, a3, b1, b2, b3,
                              c1, c2, c3, d1, d2, d3,
                              e1, e2, e3, f1, f2, f3,
                              g1, g2, g3, h1, h2, h3,
                              i1, i2, i3, j1, j2, j3,
                              k1, k2, k3, l1, l2, l3,
                              m1, m2, m3, n1, n2, n3,
                              o1, o2, o3, p1, p2, p3,
                              q1, q2, q3, r1, r2, r3,
                              s1, s2, s3, t1, t2, t3)

      matrix = [[
        [[[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
         [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
         [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
         [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]]],

        [[[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
         [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
         [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
         [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]]],

        [[[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
         [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
         [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]],
         [[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]]],

        [[[r[0], j[0]], [m[0], b[0]], [c[0], g[0]], [k[0], d[0]], [o[0], n[0]]],
         [[o[0], o[0]], [b[0], k[0]], [g[0], c[0]], [d[0], m[0]], [n[0], r[0]]],
         [[e[0], s[0]], [h[0], p[0]], [i[0], l[0]], [f[0], q[0]], [a[0], t[0]]],
         [[t[0], a[0]], [q[0], f[0]], [l[0], i[0]], [p[0], h[0]], [s[0], e[0]]]],
      ], [
        [[[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
         [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
         [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
         [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]]],

        [[[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
         [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
         [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
         [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]]],

        [[[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
         [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
         [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]],
         [[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]]],

        [[[r[1], j[1]], [m[1], b[1]], [c[1], g[1]], [k[1], d[1]], [o[1], n[1]]],
         [[o[1], o[1]], [b[1], k[1]], [g[1], c[1]], [d[1], m[1]], [n[1], r[1]]],
         [[e[1], s[1]], [h[1], p[1]], [i[1], l[1]], [f[1], q[1]], [a[1], t[1]]],
         [[t[1], a[1]], [q[1], f[1]], [l[1], i[1]], [p[1], h[1]], [s[1], e[1]]]],
      ], [
        [[[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
         [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
         [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
         [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]]],

        [[[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
         [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
         [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
         [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]]],

        [[[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
         [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
         [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]],
         [[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]]],

        [[[r[2], j[2]], [m[2], b[2]], [c[2], g[2]], [k[2], d[2]], [o[2], n[2]]],
         [[o[2], o[2]], [b[2], k[2]], [g[2], c[2]], [d[2], m[2]], [n[2], r[2]]],
         [[e[2], s[2]], [h[2], p[2]], [i[2], l[2]], [f[2], q[2]], [a[2], t[2]]],
         [[t[2], a[2]], [q[2], f[2]], [l[2], i[2]], [p[2], h[2]], [s[2], e[2]]]],
      ]]

      probabilities = [[
        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],

        [[[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]],
         [[0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025], [0.025, 0.025]]],
      ]]

      intervals = [-0.8991, -0.8982, -0.79865, -0.6991,
                      -0.5, -0.3750,  -0.1250,  0.1250,
                    0.3750,     0.5,   0.6991, 0.79865,
                    0.8982,  0.8991,  0.89955,  0.9000]

      symbols           = matrix[0]
      established_canon = matrix[1]
      counterfactuals   = matrix[2]

      row_options = [0, 1, 2, 3]
      col_options = [0, 1, 2, 3]
      arr_options = [0, 1, 2, 3, 4]
      lim_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
      cur_lim = lim_options.sample

      current_interval = intervals.sample

      current_symbol         = symbols[cur_row][cur_col][cur_arr][cur_lim]
      current_canon          = established_canon[cur_row][cur_col][cur_arr][cur_lim]
      current_counterfactual = counterfactuals[cur_row][cur_col][cur_arr][cur_lim]
      current_probability    = probabilities[cur_row][cur_col][cur_arr][cur_lim] * current_interval
    end
  end

  class IntemediateSimulations
    def self.predict_patchwork(b, c, d, f, g, a, e, i, o, u)
      [[[[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]]], [[[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]]], [[[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]]], [[[f, a], [f, e], [f, i], [f, o], [f, u]], [[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]]], [[[g, a], [g, e], [g, i], [g, o], [g, u]], [[b, a], [b, e], [b, i], [b, o], [b, u]], [[c, a], [c, e], [c, i], [c, o], [c, u]], [[d, a], [d, e], [d, i], [d, o], [d, u]], [[f, a], [f, e], [f, i], [f, o], [f, u]]]]
    end

    def self.patchwork_con(a, c, d, e, g)
      [a, c, d, e, g].sample
    end

    def self.patchwork_row(a, c, d, e, g)
      [a, c, d, e, g].sample
    end

    def self.patchwork_col(a, c, d, e, g)
      [a, c, d, e, g].sample
    end

    def self.patchwork_arr(a, c)
      [a, c].sample
    end

    def self.patchwork_ml(*args)
      b1, b2, c1, c2, d1, d2,
      f1, f2, g1, g2, a1, a2,
      e1, e2, i1, i2, o1, o2,
      u1,                 u2 = args

      current_symbol      = predict_patchwork(b1, c1, d1, f1, g1, a1, e1, i1, o1, u1)
      current_description = predict_patchwork(b2, c2, d2, f2, g2, a2, e2, i2, o2, u2)

      current_probability = predict_patchwork(0.0625, 0.125, 0.23425, 0.3435, 0.45275, 0.562, 0.67125, 0.7805, 0.88975, 0.944375)

      con = patchwork_con(0, 1, 2, 3, 4)
      row = patchwork_row(0, 1, 2, 3, 4)
      col = patchwork_col(0, 1, 2, 3, 4)
      arr = patchwork_arr(0, 1)

      symbol      = current_symbol[con][row][col][arr]
      description = current_description[con][row][col][arr]
      probability = current_probability[con][row][col][arr]

      con = patchwork_con(0, 1, 2, 3, 4)
      row = patchwork_row(0, 1, 2, 3, 4)
      col = patchwork_col(0, 1, 2, 3, 4)
      arr = patchwork_arr(0, 1)

      offset      = current_probability[con][row][col][arr]

      final = probability * offset

      converted_odds_favor   = 1 / final
      converted_odds_against = 1 / (1 - final)

      [symbol, description, "#{converted_odds_favor} / #{converted_odds_against}"]
    end
  end
  
  class GuillotinesAndGallows
    #################################################################################
    #                                Predict Tethering                              #
    #################################################################################
    def self.scaffold_metrics(sh, sw, sd)
      [[[sh, sh, sh], [sh, sh, sw], [sh, sh, sd]],
       [[sw, sw, sh], [sw, sw, sw], [sw, sw, sd]],
       [[sd, sd, sh], [sd, sd, sw], [sd, sd, sd]]]
    end

    def self.rope_metrics(rl, rw, rt)
      [[[rl, rl, rl], [rl, rl, rw], [rl, rl, rt]],
       [[rw, rw, rl], [rw, rw, rw], [rw, rw, rt]],
       [[rt, rt, rl], [rt, rt, rw], [rt, rt, rt]]]
    end

    def self.gallows(*args)
      scaffold_height, scaffold_width, scaffold_depth,
      rope_length,     rope_width,     rope_tensil     = args

      ## Checks if scaffold inputs are valid.
      if scaffold_height.nil?
        puts "Error: There is no scaffold height information."

        abort
      end

      if scaffold_width.nil?
        puts "Error: There is no scaffold weight information."

        abort
      end

      if scaffold_depth.nil?
        puts "Error: There is no scaffold depth information."

        abort
      end

      ## Checks if rope inputs are valid.
      if rope_length.nil?
        puts "Error: There is no rope length information."

        abort
      end

      if rope_width.nil?
        puts "Error: There is no rope width information."

        abort
      end

      if rope_tensil.nil?
        puts "Error: There is no rope tensil strength information."

        abort
      end

      scaffold_trivia = scaffold_metrics(scaffold_height, scaffold_width, scaffold_depth)
      rope_trivia     = rope_metrics(rope_length, rope_width, rope_tensil)

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]

      ## Preselectors
      nrow_options = [-1, -2, -3]
      ncol_options = [-1, -2, -3]
      narr_options = [-1, -2, -3]

      nrow = nrow_options.sample
      ncol = ncol_options.sample
      narr = narr_options.sample

      cur_row = row_options[nrow]
      cur_col = col_options[ncol]
      cur_arr = arr_options[narr]

      current_scaffolding = scaffold_trivia[cur_row][cur_col][cur_arr]
      current_tether      = rope_trivia[cur_row][cur_col][cur_arr]

      [current_scaffolding, current_tether]
    end

    #################################################################################
    #                             Predict Disconnection                             #
    #################################################################################
    def self.scaffold_metrics(sh, sw, sd)
      [[[sh, sh, sh], [sh, sh, sw], [sh, sh, sd]],
       [[sw, sw, sh], [sw, sw, sw], [sw, sw, sd]],
       [[sd, sd, sh], [sd, sd, sw], [sd, sd, sd]]]
    end

    def self.gprowess(gh, gd, gs)
      [[[gh, gh, gh], [gh, gh, gd], [gh, gh, gs]],
       [[gw, gw, gh], [gw, gw, gd], [gw, gw, gs]],
       [[gs, gs, gh], [gs, gs, gd], [gs, gs, gs]]]
    end

    def self.guillotine(*args)
      scaffold_height,     scaffold_width, scaffold_depth,
      guillotine_height, guillotine_depth, blade_sharpness = args

      ## Checks if scaffold inputs are valid.
      if scaffold_height.nil?
        puts "Error: There is no scaffold height information."

        abort
      end

      if scaffold_width.nil?
        puts "Error: There is no scaffold weight information."

        abort
      end

      if scaffold_depth.nil?
        puts "Error: There is no scaffold depth information."

        abort
      end

      ## Checks if rope inputs are valid.
      if guillotine_height.nil?
        puts "Error: There is no guillotine height information."

        abort
      end

      if guillotine_depth.nil?
        puts "Error: There is no guillotine depth information."

        abort
      end

      if blade_sharpness.nil?
        puts "Error: There is no guillotine blade sharpness information."

        abort
      end

      scaffold_trivia   = scaffold_metrics(scaffold_height, scaffold_width, scaffold_depth)
      guillotine_trivia = gprowess(guillotine_height, guillotine_depth, blade_sharpness)

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]

      ## Preselectors
      nrow_options = [-1, -2, -3]
      ncol_options = [-1, -2, -3]
      narr_options = [-1, -2, -3]

      nrow = nrow_options.sample
      ncol = ncol_options.sample
      narr = narr_options.sample

      cur_row = row_options[nrow]
      cur_col = col_options[ncol]
      cur_arr = arr_options[narr]

      current_scaffolding   = scaffold_trivia[cur_row][cur_col][cur_arr]
      current_disconnection = rope_trivia[cur_row][cur_col][cur_arr]

      [current_scaffolding, current_disconnection]
    end
  end
end

module Maps
  class PlayerMaps
    def draw_map(map, p_y, p_x, p_char)
      map.each_with_index do |row, y|
        row.each_with_index do |tile, x|
    
          if y == p_y && x == p_x
            print p_char
          else
            print tile
          end
        end

        puts "" # Move to the next line
      end
    end  

    def display_map(player_pos_y, player_pos_x, e_char)
      map = [
        ["#", "#", "#", "#", "#", "#", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", ".", ".", ".", ".", ".", "#"],
        ["#", "#", "#", "#", "#", "#", "#"],
      ]

      player_y = player_pos_y
      player_x = player_pos_x
      enemy_char = e_char

      draw_map(map, player_y, player_x, enemy_char)
    end
  end

  class EnemyMaps
  end

  class LootMaps
  end

  class TrapMaps
  end

  class NexusPointMaps
  end

  class FirepoleNodes
  end
end

module LegacyDSL
  class Cerberus
    def self.convert_from_piano_to_percent(fake_percent)
      # if number is 0.eaaaaf, convert to real percent
      real_percent = fake_percent.tr ".cdefgab", ".0123456"
      real_percent = real_percent.to_f
  
      real_percent
    end

    ## Closer to the original intent, where each head represents unfalsifiable probability.
    def self.cerberus_piano(a, b, c, d)
      first_value  = convert_from_piano_to_percent(a) # a.tr ".cdefgab", ".0123456"  #.to_f
      second_value = convert_from_piano_to_percent(b) # b.tr ".cdefgab", ".0123456" #.to_f
      third_value  = convert_from_piano_to_percent(c) # c.tr ".cdefgab", ".0123456"  #.to_f
  
      first_value  = ( 1 / first_value ) ** d
      second_value = ( 1 / second_value ) ** d
      third_value  = ( 1 / third_value ) ** d

      "#{a}, #{b}, #{c} is processed in parallel."

      cerberus = [ first_value, second_value, third_value ]
    end

    ## This handles coverted probabilities.
    def self.cerberus(a, b, c, d)  
      first_value  = ( 1 / a ) ** d
      second_value = ( 1 / b ) ** d
      third_value  = ( 1 / c ) ** d

      "#{a}, #{b}, #{c} is processed in parallel."
    
      [ first_value, second_value, third_value ]
    end
  end

  ###############################################################################################################
  #                                              Basic Investigatif                                             #
  ###############################################################################################################
  class Investigatif
    def self.nom(a)
      "Mes nom est #{a}."
    end

    def self.ninom(a)
      "Mes nom est ne #{a}."
    end

    def self.buttai(b)
      "C'est un/une #{b}."
    end

    def self.nibuttai(b)
      "C'est non un/une #{b}."
    end

    def self.temps(c)
      "Le temp est #{c}."
    end

    def self.netemps(c)
      "Le temp est ne #{c}."
    end

    def self.fukin(d)
      "Je suis en le voisinage de #{d}."
    end

    def self.nifukin(d)
      "Je suis ne en le voisinage de #{d}."
    end

    def self.motif(e)
      "Mes raison pour ce est #{e}."
    end

    def self.nemotif(e)
      "Mes raison pour ce est ne #{e}."
    end

    def self.hono(f)
      "Mois methode pour le fabrication mes objectifs est #{f}."
    end

    def self.nihono(f)
      "Mois methode pour le fabrication mes objectifs est ne #{f}."
    end

    ## Unite specific people at a time and place
    def self.unir(a, b, c)
      "Je avoir unif a #{a} avec #{b} en the heure de #{c}."
    end

    def self.neunir(a, b, c)
      "Je ne avoir unif avec #{a} avec #{b} a #{c}."
    end

    ## Ego specific people what they think of and how to do it.
    def self.jiko(a, b, c)
      "Vous avoir damande moi #{a} a propos #{b} par #{c}."
    end

    def self.nijiko(a, b, c)
      "Vous ne avoir damande moi #{a} a propos #{b} par #{c}."
    end

    ## Archetype why a specific symbol happened.
    def self.genkei(a)
      "Je suis un etudiant a propos #{a}."
    end

    def self.nigenkei(a)
      "Je suis ne un etudiant a propos #{a}."
    end

    ## Derived from the term Sabot De Bois and Fensu in Japanese, indicates a lack of specific opinion about ancient artifacts.
    def self.sabofensu(a)
      "Moi ne avoir un avis de #{a}"
    end

    def self.nesabofensu(a)
      "Je pense de avoir le impact de #{a}"
    end

    # Rack of loosely tethered shoes represent moving knowledge to other domains.
    # The #{a} must be taken from #{b} and relocated at #{c} and saved for later.
    def self.saborakku(a)
      "Moi se deplacer un avis de #{a}"
    end

    # The impact of knowledge transferred to a different domain.
    def self.nesaborakku(a)
      "Moi se nedeplacer un avis de #{a}"
    end

    ## Museum compression
    def self.musee_comprime(a)
      "cette es musee comprime #{a}"
    end

    def self.ne_musee_comprime(a)
      "cette es ne musee comprime #{a}"
    end

    ## Instructing a doll to sit down.
    def self.poupee_sassoir(a)
      "Je avoir s'assoir en le chaise a #{a}."
    end

    ## Instructing a doll to not sit down.
    def self.ne_poupee_sassoir(a)
      "Je ne avoir s'assoir en le chaise a #{a}."
    end

    # That #{a} is warped into a black expanse.
    def self.noremodei(a)
      "Cette #{a} est noermodeios."
    end

    # That impression of #{a} that has warped into a black expanse.
    def self.ninoremodei(a)
      "Cette #{a} est anos ninoermodeios."
    end

    # to take abstract concepts and form them into a shape as if moved into a gravitic environment. 
    # forme de gravité
    def self.graviteformee(a, b)
      new_word = [a, b]

      "Le #{a} es uni avec #{b}: #{new_word[0]}#{new_word[1]}"
    end

    def self.negraviteformee(a, b)
      new_word = [a, b]

      "Le #{a} es ne uni avec #{b}: #{new_word[0]}#{new_word[1]}"
    end

    def self.incongruisho(a, b, c) # Turn off the television
      "The #{a} must be taken from #{b} and disposed of at #{c} and forgotten about."
    end

    # neincongruisho
    def self.neincongruisho(a, b, c) # Turn off the television
      "The impact of #{a} from the pattern of #{b} in the context of #{c}."
    end

    ###############################################################################################################
    #                                           Hybrid FUnctions                                                  #
    ###############################################################################################################
    # cette_incongruisho(cette("pomme", "rouge"), "apple", "the table", "garbage can")
    def self.cette_incongruisho(i, a, b, c)
      "#{i}: The #{a} has been found to have a pattern of #{b} in the context of #{c}."
    end

    # maisette_incongruisho(maisette("pomme", "rouge"), "apple", "the table", "garbage can")
    def self.maisette_incongruisho(i, a, b, c)
      "#{i}: The #{a} has been found to have a pattern of #{b} in the context of #{c}."
    end

    # sinon_incongruisho(maisette("pomme", "rouge"), "apple", "the table", "garbage can")
    def self.sinon_incongruisho(i, a, b, c)
      "#{i}: The #{a} has been found to have a pattern of #{b} in the context of #{c}."
    end

    def self.sabofensu_incongruisho(i, a, b, c)
      "I've forgotten about the impact: #{a} must be taken from #{b} and disposed of at #{c} and forgotten about."
    end

    def self.saborakku_incongruisho(i, a, b, c)
      "I must recheck: #{a} must be taken from #{b} and relocated to #{c} for research purposes."
    end

    def self.sabofensu_neincongruisho(i, a, b, c)
      "I must recheck the impact: I've forgotten #{a} must have been taken from #{b} and disposed of at #{c}."
    end

    def saborakku_neincongruisho(i, a, b, c)
      "I must recheck the impact: #{a} must be taken from #{b} and relocated to #{c} for research purposes."
    end

    ##########################################################################################
    #                                Layered Contradiction                                   #
    ##########################################################################################
    # This DSL is for handling contradictions and descrepancies in datasets, using between   #
    # that specified as A, and that specified as B, in order to evaluate what their          #
    # their difference is.                                                                   #
    ##########################################################################################
    def self.layer_contradiction(a, b)
      "#{a} is a contradiction of #{b}."
    end

    # Layer contradiction
    def self.couchemujun(a, b)
      "#{a} is a contradiction of #{b}."
    end

    # Mitigate contradiction
    def self.necouchemujun(a, b)
      "The impact or mitigation of contradiction #{a} and #{b} in the void."
    end

    # Layer descrepancy
    def self.couchesogo(a, b)
      "There is a descrepancy between #{a} and #{b}."
    end

    # Mitigate descrepancy
    def self.necouchesogo(a, b)
      "The impact or mitigation of the descrepancy between #{a} and #{b}."
    end

    ## Empty the layers of contradiction
    def self.couchemujunkyo(a, b) # [ Ku xa mun uh ki xoh ]
      "The layers between #{a} and #{b} are empty."
    end

    ## Emtpy the layers of descrepancy
    def self.couchesogokyo(a, b) # [ Ku xa svo goh ki xoh ]
      "The impact or mitigation the layers between #{a} and #{b} being empty."
    end
    
    ##########################################################################################################
    #                                       Daily And Nightly Activities                                     #
    ##########################################################################################################
    #          This documents daily and nightly activities with an agentic MC that the user instructs.       #
    ##########################################################################################################
    def self.park_car(a, b)
      "#{a} parks the car in #{b}."
    end

    def self.meet_friend(a, b)
      "#{a} meets a friend over at #{b}."
    end

    def self.discuss_history(a, b)
      "#{a} discusses personal history with #{b}."
    end

    def self.collaborate(a, b, c)
      "#{a} and #{b} collaborate on #{c}."
    end

    def self.extract_persona(a, b, c)
      "Extract #{a} from #{b}, as a is aware of c"
    end

    def self.contain_leakage(a, b)
      "#{a} contains leakage of #{b}."
    end

    def self.differentiate_holopersona(a, b)
      "#{a} differentiates holopersona #{b}"
    end

    def self.persona_select_item(a, b)
      "#{a} select item #{b}"
    end

    def self.soda_fountain(a, b)
      "#{a} located in #{b}"
    end

    def self.joker_the_babarbian(a, b)
      "#{a} is a #{b}"
    end

    def self.is_back_same_size(a, b)
      "#{a} is size of #{b} #{affirmation}"
    end

    def self.observe_wendigo_poodle(a, b, c)
      "#{a} and b observe the wendigo poodle. It destroys photographs of it when you take them. c is where it concentrates at a specific hour."
    end

    def self.connverted_porch(a, b)
      "#{a} and b having become an outside porch."
    end

    def self.dormatory(a, b)
      "#{a} is sleeping in dormatory #{b}"
    end

    def self.shared_restroom(a, b)
      "#{a} shares a restroom with guest #{b}"
    end

    def self.daily_activities(a, b, c, d, e, f, g, h, i, j)
      "#{a} #{b} #{c} #{d} #{e} #{f} #{g} #{h} #{i} #{j}"
    end

    def self.nightly_activities(a, b, c, d, e)
      "#{a} #{b} #{c} #{d} #{e}"
    end

    def self.false_invoice(a, b)
      "#{a} filed a false invoice to #{b}."
    end

    def self.false_information(a, b)
      "#{a} planted false information in #{b}."
    end

    def self.tug_at_raincoat(a, b)
      "#{a} tugged at the raincoat of #{b}."
    end

    # Derived from "gladius black", a mythological sword that absorbs all light.
    def self.gehadisoneros(a b)
      "#{a} est le gehadisonaros de #{b}."
    end

    # The space that which the black gladius once took up.
    def self.negehadisoneros(a, b)
      "Le espace de #{a} c'est comme un gehadisonaros de #{b}."
    end

    ## Sangui De Shiyuzumi -- Cinnabar red sumi ink laced with blood
    def self.svaneguxixumos(a, b)
      "#{a} is laced with the color of blood and #{b}."
    end

    def self.nesvaneguxixumos(a, b)
      "#{a} is laced with the color of blood and #{b}."
    end
  end
end

class Globals
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.create_global(file_name, file_content), File.open(file_name, "w") { |f| f.puts file_content }
end

module LoreGenerator
  class Language
    def self.generate_phrase
      word_classes = [[
        [
          [["Le",  "Le"], ["Le",  "La"], ["Le",  "Les"]],
          [["La",  "Le"], ["La",  "La"], ["La",  "Les"]],
          [["Les", "Le"], ["Les", "La"], ["Les", "Les"]],
        ], [
          [["Anu",  "Anu"], ["Anu",  "Ana"], ["Anu",  "Anos"]],
          [["Ana",  "Anu"], ["Ana",  "Ana"], ["Ana",  "Anos"]],
          [["Anos", "Anu"], ["Anos", "Ana"], ["Anos", "Anus"]],
        ], [
          [["Lanu",  "Lanu"], ["Lanu",  "Lana"], ["Lanu",  "Lanos"]],
          [["Lana",  "Lanu"], ["Lana",  "Lana"], ["Lana",  "Lanos"]],
          [["Lanos", "Lanu"], ["Lanos", "Lana"], ["Lanos", "Lanos"]],
        ],
      ], [
        [
          [["El",  "El"], ["El",  "Al"], ["El",  "Els"]],
          [["Al",  "El"], ["Al",  "Al"], ["Al",  "Els"]],
          [["Els", "El"], ["Els", "Al"], ["Els", "Els"]],
        ], [
          [["Nua",  "Naa"], ["Nua",  "Naa"], ["Nua",  "Nosa"]],
          [["Naa",  "Naa"], ["Naa",  "Naa"], ["Naa",  "Nosa"]],
          [["Nosa", "Naa"], ["Nosa", "Naa"], ["Nosa", "Nosa"]],
        ], [
          [["Nula",  "Nula"], ["Nula",  "Nala"], ["Nula",  "Nosal"]],
          [["Nala",  "Nula"], ["Nala",  "Nala"], ["Nala",  "Nosal"]],
          [["Nosal", "Nula"], ["Nosal", "Nala"], ["Nosal", "Nosal"]],
        ],
      ]]

      context_window = [0, 1, 2]
      row_options    = [0, 1, 2]
      col_options    = [0, 1, 2]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("data/npc/dialogue/sanity.txt").to_i

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_word_class = word_classes[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      ## This covers the generation of classified nouns.
      ho   = ["homme",        "ommehay"]
      fe   = ["femme",        "emmefay"]
      fi   = ["fille",        "illefay"]
      ga   = ["garcon",       "arcongay"]
      ta   = ["tante",        "antetay"]
      oj   = ["oncle",        "cleoney"]
      cofi = ["cousinfille",  "ousincay illefay"]
      coga = ["cousingarcon", "ousincay arcongay"]
      grm  = [ "grandmere",   "randgay eremay"]
      grp  = [ "grandpere",   "randgay erepay"]

      ct   = [    "chat",      "atchay"]
      ch   = [   "chien",     "ienchay"]
      oi   = [  "oiseau",    "seauoiay"]
      gr   = [  "souris",     "ourisay"]
      ou   = [    "ours",      "ursoay"]
      wo   = [ "orgueil",   "gueiloray"]
      pr   = ["ostritch", "ritchostray"]
      po   = [  "jiraff",    "iraffjay"]
      pi   = ["écureuil",  "ureuilecay"]

      m    = ["maison", "aisonmay"]
      c    = [ "cabin",  "abincay"]
      e    = [ "ecole",   "coleay"]

      oju  = [   "ojijaku",    "jijakuoay"]
      neo  = ["ne ojijaku", "ne jijakuoay"]

      nouns_sanity = [[
        [[ho[0],   ho[0]], [ho[0],   fe[0]], [ho[0],   fi[0]], [ho[0],   ga[0]], [ho[0],   ta[0]], [ho[0],   oj[0]], [ho[0],   cofi[0]], [ho[0],   coga[0]], [ho[0],   grm[0]], [ho[0],   grp[0]]],
        [[fe[0],   ho[0]], [fe[0],   fe[0]], [fe[0],   fi[0]], [fe[0],   ga[0]], [fe[0],   ta[0]], [fe[0],   oj[0]], [fe[0],   cofi[0]], [fe[0],   coga[0]], [fe[0],   grm[0]], [fe[0],   grp[0]]],
        [[fi[0],   ho[0]], [fi[0],   fe[0]], [fi[0],   fi[0]], [fi[0],   ga[0]], [fi[0],   ta[0]], [fi[0],   oj[0]], [fi[0],   cofi[0]], [fi[0],   coga[0]], [fi[0],   grm[0]], [fi[0],   grp[0]]],
        [[ga[0],   ho[0]], [ga[0],   fe[0]], [ga[0],   fi[0]], [ga[0],   ga[0]], [ga[0],   ta[0]], [ga[0],   oj[0]], [ga[0],   cofi[0]], [ga[0],   coga[0]], [ga[0],   grm[0]], [ga[0],   grp[0]]],
        [[ta[0],   ho[0]], [ta[0],   fe[0]], [ta[0],   fi[0]], [ta[0],   ga[0]], [ta[0],   ta[0]], [ta[0],   oj[0]], [ta[0],   cofi[0]], [ta[0],   coga[0]], [ta[0],   grm[0]], [ta[0],   grp[0]]],
        [[oj[0],   ho[0]], [oj[0],   fe[0]], [oj[0],   fi[0]], [oj[0],   ga[0]], [oj[0],   ta[0]], [oj[0],   oj[0]], [oj[0],   cofi[0]], [oj[0],   coga[0]], [oj[0],   grm[0]], [oj[0],   grp[0]]],
        [[cofi[0], ho[0]], [cofi[0], fe[0]], [cofi[0], fi[0]], [cofi[0], ga[0]], [cofi[0], ta[0]], [cofi[0], oj[0]], [cofi[0], cofi[0]], [cofi[0], coga[0]], [cofi[0], grm[0]], [cofi[0], grp[0]]],
        [[coga[0], ho[0]], [coga[0], fe[0]], [coga[0], fi[0]], [coga[0], ga[0]], [coga[0], ta[0]], [coga[0], oj[0]], [coga[0], cofi[0]], [coga[0], coga[0]], [coga[0], grm[0]], [coga[0], grp[0]]],
        [[grm[0],  ho[0]], [grm[0],  fe[0]], [grm[0],  fi[0]], [grm[0],  ga[0]], [grm[0],  ta[0]], [grm[0],  oj[0]], [grm[0],  cofi[0]], [grm[0],  coga[0]], [grm[0],  grm[0]], [grm[0],  grp[0]]],
        [[grp[0],  ho[0]], [grp[0],  fe[0]], [grp[0],  fi[0]], [grp[0],  ga[0]], [grp[0],  ta[0]], [grp[0],  oj[0]], [grp[0],  cofi[0]], [grp[0],  coga[0]], [grp[0],  grm[0]], [grp[0],  grp[0]]],
      ], [
        [[ct[0], ct[0]], [ct[0], ch[0]], [ct[0], oi[0]], [ct[0], gr[0]], [ct[0], wo[0]], [ct[0], ou[0]], [ct[0], pr[0]], [ct[0], po[0]]],
        [[ch[0], ct[0]], [ch[0], ch[0]], [ch[0], oi[0]], [ch[0], gr[0]], [ch[0], wo[0]], [ch[0], ou[0]], [ch[0], pr[0]], [ch[0], po[0]]],
        [[oi[0], ct[0]], [oi[0], ch[0]], [oi[0], oi[0]], [pi[0], gr[0]], [oi[0], wo[0]], [oi[0], ou[0]], [oi[0], pr[0]], [oi[0], po[0]]],
        [[gr[0], ct[0]], [gr[0], ch[0]], [gr[0], oi[0]], [gr[0], gr[0]], [gr[0], wo[0]], [gr[0], ou[0]], [gr[0], pr[0]], [gr[0], po[0]]],
      ], [
        [[m[0], m[0]], [m[0], c[0]], [m[0], e[0]]],
        [[c[0], m[0]], [c[0], c[0]], [c[0], e[0]]],
        [[e[0], m[0]], [e[0], c[0]], [e[0], e[0]]],
      ], [
        [[oju[0], oju[0]], [oju[0], neo[0]]],
        [[neo[0], oju[0]], [neo[0], neo[0]]],
      ]]

      nouns_insanity = [[
        [[ho[1],   ho[1]], [ho[1],   fe[1]], [ho[1],   fi[1]], [ho[1],   ga[1]], [ho[1],   ta[1]], [ho[1],   oj[1]], [ho[1],   cofi[1]], [ho[1],   coga[1]], [ho[1],   grm[1]], [ho[1],   grp[1]]],
        [[fe[1],   ho[1]], [fe[1],   fe[1]], [fe[1],   fi[1]], [fe[1],   ga[1]], [fe[1],   ta[1]], [fe[1],   oj[1]], [fe[1],   cofi[1]], [fe[1],   coga[1]], [fe[1],   grm[1]], [fe[1],   grp[1]]],
        [[fi[1],   ho[1]], [fi[1],   fe[1]], [fi[1],   fi[1]], [fi[1],   ga[1]], [fi[1],   ta[1]], [fi[1],   oj[1]], [fi[1],   cofi[1]], [fi[1],   coga[1]], [fi[1],   grm[1]], [fi[1],   grp[1]]],
        [[ga[1],   ho[1]], [ga[1],   fe[1]], [ga[1],   fi[1]], [ga[1],   ga[1]], [ga[1],   ta[1]], [ga[1],   oj[1]], [ga[1],   cofi[1]], [ga[1],   coga[1]], [ga[1],   grm[1]], [ga[1],   grp[1]]],
        [[ta[1],   ho[1]], [ta[1],   fe[1]], [ta[1],   fi[1]], [ta[1],   ga[1]], [ta[1],   ta[1]], [ta[1],   oj[1]], [ta[1],   cofi[1]], [ta[1],   coga[1]], [ta[1],   grm[1]], [ta[1],   grp[1]]],
        [[oj[1],   ho[1]], [oj[1],   fe[1]], [oj[1],   fi[1]], [oj[1],   ga[1]], [oj[1],   ta[1]], [oj[1],   oj[1]], [oj[1],   cofi[1]], [oj[1],   coga[1]], [oj[1],   grm[1]], [oj[1],   grp[1]]],
        [[cofi[1], ho[1]], [cofi[1], fe[1]], [cofi[1], fi[1]], [cofi[1], ga[1]], [cofi[1], ta[1]], [cofi[1], oj[1]], [cofi[1], cofi[1]], [cofi[1], coga[1]], [cofi[1], grm[1]], [cofi[1], grp[1]]],
        [[coga[1], ho[1]], [coga[1], fe[1]], [coga[1], fi[1]], [coga[1], ga[1]], [coga[1], ta[1]], [coga[1], oj[1]], [coga[1], cofi[1]], [coga[1], coga[1]], [coga[1], grm[1]], [coga[1], grp[1]]],
        [[grm[1],  ho[1]], [grm[1],  fe[1]], [grm[1],  fi[1]], [grm[1],  ga[1]], [grm[1],  ta[1]], [grm[1],  oj[1]], [grm[1],  cofi[1]], [grm[1],  coga[1]], [grm[1],  grm[1]], [grm[1],  grp[1]]],
        [[grp[1],  ho[1]], [grp[1],  fe[1]], [grp[1],  fi[1]], [grp[1],  ga[1]], [grp[1],  ta[1]], [grp[1],  oj[1]], [grp[1],  cofi[1]], [grp[1],  coga[1]], [grp[1],  grm[1]], [grp[1],  grp[1]]],
      ], [
        [[ct[1], ct[1]], [ct[1], ch[1]], [ct[1], oi[1]], [ct[1], gr[1]], [ct[1], wo[1]], [ct[1], ou[1]], [ct[1], pr[1]], [ct[1], po[1]]],
        [[ch[1], ct[1]], [ch[1], ch[1]], [ch[1], oi[1]], [ch[1], gr[1]], [ch[1], wo[1]], [ch[1], ou[1]], [ch[1], pr[1]], [ch[1], po[1]]],
        [[oi[1], ct[1]], [oi[1], ch[1]], [oi[1], oi[1]], [pi[1], gr[1]], [oi[1], wo[1]], [oi[1], ou[1]], [oi[1], pr[1]], [oi[1], po[1]]],
        [[gr[1], ct[1]], [gr[1], ch[1]], [gr[1], oi[1]], [gr[1], gr[1]], [gr[1], wo[1]], [gr[1], ou[1]], [gr[1], pr[1]], [gr[1], po[1]]],
      ], [
        [[m[1], m[1]], [m[1], c[1]], [m[1], e[1]]],
        [[c[1], m[1]], [c[1], c[1]], [c[1], e[1]]],
        [[e[1], m[1]], [e[1], c[1]], [e[1], e[1]]],
      ], [
        [[oju[1], oju[1]], [oju[1], neo[1]]],
        [[neo[1], oju[1]], [neo[1], neo[1]]],
      ]]

      nouns       = [nouns_sanity, nouns_insanity]
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      cur_con    = context_window.sample

      if    cur_con == 0
        row_options    = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        col_options    = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]  
      elsif cur_con == 1
        row_options    = [0, 1, 2, 3]
        col_options    = [0, 1, 2, 3]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      elsif cur_con == 2
        row_options    = [0, 1, 2]
        col_options    = [0, 1, 2]
        arr_options    = [0, 1]

        # Modifies word genders based on sanity state.
        #cur_san = 0

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      elsif cur_con == 3
        row_options    = [0, 1]
        col_options    = [0, 1]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      end

      ## This covers the adjectives that follows the nouns.
      t  = ["tsin",            "sintway"] # Possibly an ox
      p  = ["petite",         "etitepay"]
      s1 = ["sucré",           "ucrepay"]
      r  = ["roudy",           "oudyray"]
      l  = ["l'éducation", "ducationley"]
      s2 = ["sages",            "agesay"]

      adjectives_sanity = [[
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
      ], [
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
      ], [
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
      ], [
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
      ], [
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
      ], [
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
      ]]

      adjectives_insanity = [[
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
      ], [
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
      ], [
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
      ], [
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
      ], [
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
      ], [
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
      ]]

      adjectives = [ adjectives_sanity, adjectives_insanity ]

      context_window = [0, 1, 2, 3, 4, 5]

      row_options    = [0, 1, 2, 3, 4, 5]
      col_options    = [0, 1, 2, 3, 4, 5]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_adjective = adjectives[current_sanity][cur_con][cur_row][cur_col][cur_arr].strip

      subjects = [[
        [["es",    "es"], ["es",    "es ne"]],
        [["es ne", "es"], ["es ne", "es ne"]],
      ], [
        [["es",    "es"], ["es",    "es ne"]],
        [["es ne", "es"], ["es ne", "es ne"]],
      ]]
  
      context_window = [0, 1]

      row_options    = [0, 1]
      col_options    = [0, 1]
      arr_options    = [0, 1]

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_subject = subjects[cur_con][cur_row][cur_col][cur_arr]

      ## This covers the verbs that come before the adverbs.
      avo = ["avoir",        "voiray"]
      cou = ["coupe",       "oupecay"]
      ser = ["serrure",       "erruresay"]
      dev = ["deverrouillage", "everrouillageday"]

      verbs_sanity = [[
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
      ], [
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
      ], [
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
      ], [
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
      ]]

      verbs_insanity = [[
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
      ], [
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
      ], [
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
      ], [
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
      ]]

      verbs = [ verbs_sanity, verbs_insanity]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      row_options    = [0, 1, 2, 3]
      col_options    = [0, 1, 2, 3]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      cur_san = 0

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_verb = verbs[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      r = ["rapidement.",     "apidementray."]
      l = ["lentement.",    "tementelay."]
      a = ["assurement.",     "surementasay."]
      t = ["tranquillement.", "quillementtranay."]

      adverbs_sanity   = [[
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
      ], [
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
      ], [
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
      ], [
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
      ]]

      adverbs_insanity = [[
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
      ], [
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
      ], [
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
      ], [
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
      ]]

      adverbs     = [ adverbs_sanity, adverbs_insanity ]
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      row_options    = [0, 1, 2, 3]
      col_options    = [0, 1, 2, 3]
      arr_options    = [0, 1]

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_adverb = adverbs[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      current_phrase = "#{chosen_word_class}_#{chosen_noun}_#{chosen_adjective}_#{chosen_subject}_#{chosen_verb}_#{chosen_adverb}".downcase
  
      current_phrase
    end
  end

  #################################################################################
  #                           Atoll Of Damnation Cemetary                         #
  #################################################################################
  # Atoll De Encaved Cimitiere - "Chemin De Hemetsu", Chemihemetsu. A sinking     #
  # island that had once been larger that is known to sink faster in the center   #
  # of the atoll. Urban legend has it it was used to enterre execution victims    #
  # beheaded by the sword, with war prisoner corpses causing the island to        #
  # gradually sink.                                                               #
  #################################################################################
  class Mythology
    def self.cstate(perform_action, *kwargs)
      if perform_action.nil? || kwargs.nil?
        "Erreur: Il y n'est kwargs ou les actions values."

        abort
      else
        player_actions = kwargs

        player_actions[0][perform_action]
      end
    end

    def self.caction(a, b, c)
      if a.nil? || b.nil? || c.nil?
        puts "Erreur: Il y n'est a, b, ou c."

        abort
      else
        actions = [
          [[a, a, a],
           [a, a, b],
           [a, a, c]],

          [[b, b, a],
           [b, b, b],
           [b, b, c]],

          [[c, c, a],
           [c, c, b],
           [c, c, c]],
        ]

        row_options = [0, 1, 2]
        col_options = [0, 1, 2]
        arr_options = [0, 1, 2]

        cur_row = row_options.sample
        cur_col = col_options.sample
        cur_arr = arr_options.sample

        next_action = actions[cur_row][cur_col][cur_arr]

        current_action  = cstate(next_action, {
          a => b,
          b => c,
          c => a,
        })

        # puts current_action
        Obelisk::DataRecycling.obelisk("Your current action is: #{current_action}.")
      end
    end

    def self.wave_data(wl, wh, wp) # length, height, period
      if wl.nil? || wh.nil? || wp.nil?
        "Erreur: Il y n'est wl, wh, ou wp."

        abort
      else
        "The wave lasted for a period of #{wp}, at a wave length of #{wl} at height of #{wh}."
      end
    end

    def self.waterlight_data(ph, pd, ps)
      if ph.nil? || pd.nil? || ps.nil?
        "Erreur: Il y n'est wl, wh, ou wp."

        abort
      else
        "The waterlight has a pole hieght of #{ph}, a pole dpeth of #{pd}, and a stability of #{ps}."
      end
    end

    def self.raiteau(*args)
      wavelength, height, period,
      pole_height, pole_depth, pole_stability = args

      pole_stability = pole_stability.tr ")", ""

      waterlight_info = [wave_data(wavelength, height, period), waterlight_data(pole_height, pole_depth, pole_stability)]

      Obelisk::DataRecycling.obelisk(waterlight_info[0])
      Obelisk::DataRecycling.obelisk(waterlight_info[1])
    end

    def self.cemetary_metrics(y, x)
      y = y.to_i
      x = x.to_i

      if y.nil? || x.nil?
        puts "Erreur: Il y n'est y ou x."

        abort
      else
        y * x
      end
    end

    def self.cavern_metrics(y, x)
      if ph.nil? || pd.nil? || ps.nil?
        puts "Erreur: Il y n'est y ou x."

        abort
      else
        y * x
      end
    end

    def self.atoll(*args)
      cemetary_y, cemetary_x, cemetary_d,
      cavern_y, cavern_x, cavern_d = args

      if cemetary_y.nil?
        puts "Erreur: Il y n'est [cemetary Y]"

        abort
      end

      if cemetary_x.nil?
        puts "Erreur: Il y n'est [cemetary X]"

        abort
      end

      if cemetary_d.nil?
        puts "Erreur: Il y n'est [cemetary Z]"

        abort
      end

      if cavern_y.nil?
        puts "Erreur: Il y n'est [cavern Y]"

        abort
      end

      if cavern_x.nil?
        puts "Erreur: Il y n'est [cavern X]"

        abort
      end

      if cavern_d.nil?
        puts "Erreur: Il y n'est [cavern Z]"

        abort
      end

      cavern_d = cavern_d.tr ")", ""

      cemetary_dance = ["Cemetary is #{cemetary_y} by #{cemetary_x} or #{cemetary_metrics(cemetary_y, cemetary_x)} at depth #{cemetary_d}",
                        "Cavern is #{cavern_y} by #{cavern_x} or #{cemetary_metrics(cavern_y, cavern_x)} at depth #{cavern_d}"]

      Obelisk::DataRecycling.obelisk(cemetary_dance[0])
      Obelisk::DataRecycling.obelisk(cemetary_dance[1])
    end

    def self.ground_radar(y, x, z, *kwargs)
      if y.nil? || x.nil? || z.nil? || kwargs.nil?
        "Erreur: Il y n'est y, x, z, ou kwargs."

        abort
      else
        features = kwargs

        size_limit = features.size
        index = 0

        size_limit.times do
          selected_feature = features[index]

          puts "#{selected_feature} at #{y} #{x} #{z}"

          Obelisk::DataRecycling.obelisk("#{selected_feature} at #{y} #{x} #{z}")

          index = index + 1
        end

        Obelisk::DataRecycling.scatter_ashes
      end
    end

    def self.measure_myth(*args)
      if args.nil?
        "Erreur: Il y n'est les values args."

        abort
      else
        a1, a2, b1, b2, c1, c2, search_space = args

        search_space = search_space.to_i

        search_space.times do
          counterfact_selection(a1, a2, b1, b2, c1, c2)

          dynamic_mode_switcher
        end

        caction("reality", "partially mythological", "mythological")
      end
    end

    def self.loup_de_foret(wolf_count, *kwargs)
      if wolf_count.nil? || kwargs.nil?
        "Erreur: Il y n'est les values wolf_count ou kwargs."

        abort
      else
        anomalous_features = kwargs

        size_limit = anomalous_features.size.to_i
        index = 0

        size_limit.times do
          current_anomaly = anomalous_features[index]

          new_iteration = current_anomaly.size
          new_index = 0

          new_iteration.times do
            puts "The precise wolf count should be #{wolf_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"
 
            urn_logic = "The precise wolf count should be #{wolf_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"

            Obelisk::DataRecycling.obelisk(urn_logic)

            new_index = new_index + 1
          end

          index = index + 1
        end

        Obelisk::DataRecycling.scatter_ashes
      end
    end

    def self.black_sheep(sheep_count, *kwargs)
      if sheep_count.nil? || kwargs.nil?
        "Erreur: Il y n'est les values sheep_count ou kwargs."

        abort
      else
        anomalous_features = kwargs

        size_limit = anomalous_features.size.to_i
        index = 0

        size_limit.times do
          current_anomaly = anomalous_features[index]

          new_iteration = current_anomaly.size
          new_index = 0

          new_iteration.times do
            puts "The precise sheep count should be #{sheep_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"
 
            urn_logic = "The precise sheep count should be #{sheep_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"

            Obelisk::DataRecycling.obelisk(urn_logic)

            new_index = new_index + 1
          end

          index = index + 1
        end

        Obelisk::DataRecycling.scatter_ashes
      end
    end

    def self.tree_count(tree_number, *kwargs)
      if tree_number.nil? || kwargs.nil?
        "Erreur: Il y n'est les values tree_number ou kwargs."

        abort
      else
        anomalous_features = kwargs

        size_limit = anomalous_features.size.to_i
        index = 0

        size_limit.times do
          current_anomaly = anomalous_features[index]

          new_iteration = current_anomaly.size
          new_index = 0

          new_iteration.times do
            puts "The precise tree count should be #{tree_number}. The current anomaly is that shouldn't be buried here is #{current_anomaly[new_index]}"
 
            urn_logic = "The precise tree count should be #{tree_number}. The current anomaly is that shouldn't be buried here is #{current_anomaly[new_index]}"

            Obelisk::DataRecycling.obelisk(urn_logic)

            new_index = new_index + 1
          end

          index = index + 1
        end

        Obelisk::DataRecycling.scatter_ashes
      end
    end
  end

  class Beastiary
  ## Loans Words
  # Cochon Au Homard - French version of Lobsterpig.
  # Robusuta Buta    - Japanese version of Lobsterpig.

  ## Standard Beasts
  # Standard enemies the mad scientist will face on her journeys.

  ### Sea Creatures
  # The spirits of pirates whom reincarnated as lobster like pig-men.

  # Cochonbuta         - [ Feminine ] La Cousinees De Le Aragnee Cochon, combines boars and lobsters.
  # Robusuta Au Homard - [ Masculine ] Le Cousines De Le Aragnee Cochon, landlocked version of Cochonbuta.

  ### Wearbears / Bear-Men
  # Standard form of the bear-man in mythology.

  # Ursinehomme        - [ Masculine ] Male version of wearbears.
  # ursinefemme        - [ Feminine ] Female version of wearbears.

  ### Kumabatto De Les Ghoules
  # Bear-bats are the vampiric version of standard wearbears, and considered undead. Can be appeased through offering them protection in their human form, and you can gain rewards for kindness.

  # Kumabatto   - The king of bear-bats.
  # Ursinepiros - The scientific name for bear-bats.

  ### Other Undead
  # The Quantumcrufied - Undead creatures whom were once men, that come back as victims of quantum crusafiction.
  end

  #################################################################################
  #                              Clothing Categorization                          #
  #################################################################################
  class ChooseYourOutfit
    ## Natural language outfit descriptions.
    def self.arc(*args)
      color, shape, size = args

      size = size.tr ")", ""

      puts "Le archette est #{color}, #{shape}, et #{size}."
    end

    def self.bow_color(c)
      c = c.strip

      "Le colour de la archette est #{c}."
    end

    def self.bow_shape(s)
      s = s.strip

      "Le shape de la archette est #{s}."
    end

    def self.bow_size(w)
      w = w.strip

      "Le taille de la archette est #{w}."
    end

    def self.hairbows(color, shape, size)
      if color.nil? || shape.nil? || size.nil?
        puts "Error: Color, Shape, or Size has not been defined."
      else
        new_color = bow_color(color)
        new_shape = bow_shape(shape)
        new_size  = bow_size(size)

        print [new_color, new_shape, new_size]

        new_color = new_color.downcase.tr ".", ""
        new_color = new_color.downcase.tr " ", "_"

        new_shape = new_shape.downcase.tr ".", ""
        new_shape = new_shape.downcase.tr " ", "_"

        new_size = new_size.downcase.tr ".", ""
        new_size = new_size.downcase.tr " ", "_"

        Obelisk::DataRecycling.obelisk(%Q(cfs :color #{new_color} :shape #{new_shape} :size #{new_size}))

        File.open("scripts/hairbow_trivia.awa", "w") { |f|
          f.puts %Q{(cfs :color #{new_color} :shape #{new_shape} :size #{new_size})}
        }
      end

      puts " "
    end

    def self.cor(*args)
      color, shape, size = args

      size = size.tr ")", ""

      puts "Le corset est #{color}, #{shape}, et #{size}."
    end

    def self.c_color(s)
      s = s.strip

      "Le colour de la corsette est #{s}."
    end

    def self.c_shape(s)
      s = s.strip

      "Le shape de la corsette est #{s}."
    end

    def self.c_size(w)
      w = w.strip

      "Le taille de la corsette est #{w}."
    end

    def self.corsets(color, shape, size)
      if color.nil? || shape.nil? || size.nil?
        puts "Error: Color, Shape, and Size has not been defined."
      else
        new_color = c_color(color)
        new_shape = c_shape(shape)
        new_size  = c_size(size)

        print [new_color, new_size, new_color]

        new_color = new_color.downcase.tr ".", ""
        new_color = new_color.downcase.tr " ", "_"

        new_shape = new_shape.downcase.tr ".", ""
        new_shape = new_shape.downcase.tr " ", "_"

        new_size = new_size.downcase.tr ".", ""
        new_size = new_size.downcase.tr " ", "_"

        Obelisk::DataRecycling.obelisk(%Q(cfs :color #{new_color} :shape #{new_shape} :size #{new_size}))

        File.open("scripts/corset_trivia.awa", "w") { |f|
          f.puts %Q{(cfs :color #{new_color} :shape #{new_shape} :size #{new_size})}
        }
      end

      puts " "
    end

    def self.jup(*args)
      color, shape, size = args

      size = size.tr ")", ""

      puts "La jupe est #{color}, #{shape}, et #{size}."
    end

    def self.s_color(s)
      s = s.strip

      "Le colour de le jupe est #{s}."
    end

    def self.s_shape(s)
      s = s.strip

      "Le shape de le jupe est #{s}."
    end

    def self.s_size(w)
      w = w.strip

      "Le taille de le jupe est #{w}."
    end

    def self.skirts(color, shape, size)
      if color.nil? || shape.nil? || size.nil?
        puts "Error: Color, Shape, and Size has not been defined."
      else
        new_color = s_color(color)
        new_shape = s_shape(shape)
        new_size  = s_size(size)

        print [new_color, new_size, new_size]

        new_color = new_color.downcase.tr ".", ""
        new_color = new_color.downcase.tr " ", "_"

        new_shape = new_shape.downcase.tr ".", ""
        new_shape = new_shape.downcase.tr " ", "_"

        new_size = new_size.downcase.tr ".", ""
        new_size = new_size.downcase.tr " ", "_"

        Obelisk::DataRecycling.obelisk(%Q(cfs :color #{new_color} :shape #{new_shape} :size #{new_size}))

        File.open("scripts/skirt_trivia.awa", "w") { |f|
          f.puts %Q{(cfs :color #{new_color} :shape #{new_shape} :size #{new_size})}
        }
      end

      puts " "
    end

    def self.bas(*args)
      color, shape, size = args

      size = size.tr ")", ""

      puts "Le sabots de bois est #{color}, #{shape}, et #{size}."
    end

    def self.st_color(s)
      s = s.strip

      "Le colour de le bas est #{s}."
    end

    def self.st_shape(s)
      s = s.strip

      "Le shape de le bas est #{s}."
    end

    def self.st_size(w)
      w = w.strip

      "Le taille de le bas est #{w}."
    end

    def self.stockings(color, shape, size)
      if color.nil? || shape.nil? || size.nil?
        puts "Error: Color, Shape, and Size has not been defined."
      else
        new_color = st_color(color)
        new_shape = st_shape(shape)
        new_size  = st_size(size)

        print [new_color, new_size, new_size]

        new_color = new_color.downcase.tr ".", ""
        new_color = new_color.downcase.tr " ", "_"

        new_shape = new_shape.downcase.tr ".", ""
        new_shape = new_shape.downcase.tr " ", "_"

        new_size = new_size.downcase.tr ".", ""
        new_size = new_size.downcase.tr " ", "_"

        Obelisk::DataRecycling.obelisk(%Q(cfs :color #{new_color} :shape #{new_shape} :size #{new_size}))

        File.open("scripts/stocking_trivia.awa", "w") { |f|
          f.puts %Q{(cfs :color #{new_color} :shape #{new_shape} :size #{new_size})}
        }
      end

      puts " "
    end

    def self.sab(*args)
      color, shape, size = args

      size = size.tr ")", ""

      puts "Le sab est #{color}, #{shape}, et #{size}."
    end

    def self.sa_color(s)
      s = s.strip

      "Le colour de le sabots de bois est #{s}."
    end

    def self.sa_shape(s)
      s = s.strip

      "Le shape de le sabots de bois  est #{s}."
    end

    def self.sa_size(w)
      w = w.strip

      "Le taille de le sabots de bois  est #{w}."
    end

    def self.clogs(color, shape, size)
      if color.nil? || shape.nil? || size.nil?
        puts "Error: Color, Shape, and Size has not been defined."
      else
        new_color = sa_color(color)
        new_shape = sa_shape(shape)
        new_size  = sa_size(size)

        print [new_color, new_size, new_size]

        new_color = new_color.downcase.tr ".", ""
        new_color = new_color.downcase.tr " ", "_"

        new_shape = new_shape.downcase.tr ".", ""
        new_shape = new_shape.downcase.tr " ", "_"

        new_size = new_size.downcase.tr ".", ""
        new_size = new_size.downcase.tr " ", "_"

        Obelisk::DataRecycling.obelisk(%Q(cfs :color #{new_color} :shape #{new_shape} :size #{new_size}))

        File.open("scripts/clogs_trivia.awa", "w") { |f|
          f.puts %Q{(cfs :color #{new_color} :shape #{new_shape} :size #{new_size})}
        }
      end

      puts " "
    end
  end

  class MorseCodeHandling
    ######################################################################################
    #                            Empilation Command Structure                            #
    ######################################################################################
    def self.wasbace(input, file_name)
      multibytes = input.split(" ")
      size_limit = multibytes.size
      index      = 0

      File.open(file_name, "w") { |f|
        f.puts "cstack"

        size_limit.times do
          f.puts multibytes[index]

          index = index + 1
        end

        f.puts "pstack"
        f.puts "cstack"
      }
    end
  end

  class TheFiveWs
    ################################################################################################
    #                                Who What When Where Why How                                   #
    ################################################################################################
    def nom(a)
      a = a.tr ")", ""

      if a.nil?
        "Erreur: Il y n'est un value [A]"

        abort
      else
        ## pushs who to the obelisk.
        Obelisk::DataRecycling.obelisk("Mes nom est #{a}.")

        ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
        Obelisk::DataRecycling.scatter_ashes

        File.open("scripts/awamachine/nomdata.awa", "a") { |f|
          f.puts <<-NOMDATA
          nom a
          NOMDATA
       }
      end
    end

    def self.buttai(b)
      b = b.tr ")", ""

      if b.nil?
        puts "Erreur: Il y n'est un value [B]"

        abort
      else
        ## pushs what to the obelisk.
        Obelisk::DataRecycling.obelisk("C'est un/une #{b}.")

        ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
        Obelisk::DataRecycling.scatter_ashes

        File.open("scripts/awamachine/buttaidata.awa", "a") { |f|
          f.puts <<-BUTTAIDATA
          buttai b
          BUTTAIDATA
        }
      end
    end

    def self.temps(c)
      c = c.tr ")", ""

      if c.nil?
        puts "Erreur: Il y n'est un value [C]"

        abort
      else
        ## pushs when to the obelisk.
        Obelisk::DataRecycling.obelisk("Le temp est #{c}.")

        ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
        Obelisk::DataRecycling.scatter_ashes

        File.open("scripts/awamachine/tempsdata.awa", "a") { |f|
          f.puts <<-TEMPSDATA
          temps c
          TEMPSDATA
        }
      end
    end

    # nda nde ndi ndo ndu
    def self.fukin(d)
      d = d.tr ")", ""

      if d.nil?
        "Erreur: Il y n'est un value [d]"

        abort
      else
        ## pushs when to the obelisk.
        Obelisk::DataRecycling.obelisk("Je suis en le voisinage de #{d}.")

        ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
        Obelisk::DataRecycling.scatter_ashes

        File.open("scripts/awamachine/fukindata.awa", "a") { |f|
          f.puts <<-FUKINDATA
          temps c
          FUKINDATA
        }   
      end
    end

    def self.motif(e)
      e = e.tr ")", ""

      if e.nil?
        "Erreur: Il y n'est un value [e]"

        abort
      else
        puts "Mes raison pour ce est #{e}."
      end
    end

    def self.hono(f)
      f = f.tr ")", ""

      if f.nil?
        "Erreur: Il y n'est un value [f]"

        abort
      else
        puts "Mois methode pour le fabrication mes objectifs est #{f}."
      end
    end

    def self.jiko(a, b, c)
      c = c.tr ")", ""

      if a.nil? || b.nil? || c.nil?
        puts "Erreur: Il y n'est un value [a b c]"

        abort
      else
        puts "Vous avoir damande moi #{a} a propos #{b} par #{c}."
      end
    end

    ## Unite specific people at a time && place
    def self.unir(a, b, c)
      c = c.tr ")", ""

      if a.nil? || b.nil? || c.nil?
        puts "Erreur: Il y n'est un value [a b c]"

        abort
      else
        puts "Je avoir unif avec #{a} avec #{b} a #{c}."
      end
    end

    def self.genkei(a)
      a = a.tr ")", ""

      if a.nil?
        puts "Erreur: Il y n'est un value [a]"

        abort
      else
        puts "Je suis un etudiant a propos #{a}."
      end
    end

    def self.musee_comprime(a)
      a = a.tr ")", ""

      if a.nil?
        "Erreur: Il y n'est un value [a]"

        abort
      else
        puts "Cette musee comprime #{a}."
      end
    end

    # That is a black expanse / remodel.
    def self.noremodei(a)
      a = a.tr ")", ""

      if a.nil?
        "Erreur: Il y n'est un value [a]"

        abort
      else
        puts "Cette #{a} est noermodeios."
      end
    end

    def self.ninom(a)
      a = a.tr ")", ""

      if a.nil?
        "Erreur: Il y n'est un value [a]"

        abort
      else
        puts "Mes nom est ne #{a}."
      end
    end

    def self.nibuttai(b)
      b = b.tr ")", ""

      if b.nil?
        "Erreur: Il y n'est un value [b]"

        abort
      else
        puts "C'est non un/une #{b}."
      end
    end

    def self.netemps(c)
      c = c.tr ")", ""

      if c.nil?
        "Erreur: Il y n'est un value [c]"

        abort
      else
        puts "Le temp est ne #{c}."
      end
    end

    def nifukin(d)
      d = d.tr ")", ""

      if d.nil?
        "Erreur: Il y n'est un value [d]"

        abort
      else
        puts "Je suis ne en le voisinage de #{d}."
      end
    end

    def nemotif(e)
      e = e.tr ")", ""

      if e.nil?
        "Erreur: Il y n'est un value [e]"

        abort
      else
        puts "Mes raison pour ce est ne #{e}."
      end
    end

    def self.nihono(f)
      f = f.tr ")", ""

      if f.nil?
        "Erreur: Il y n'est un value [f]"

        abort
      else
        puts "Mois methode pour le fabrication mes objectifs est ne #{f}."
      end
    end

    ## Disunification
    def self.neunir(a, b, c)
      c = c.tr ")", ""

      if a.nil? || b.nil? || c.nil?
        "Erreur: Il y n'est un value [a b c]"

        abort
      else
        puts "Je ne avoir unif avec #{a} avec #{b} a #{c}."
      end
    end

    def self.nijiko(a, b, c)
      c = c.tr ")", ""

      if a.nil? || b.nil? || c.nil?
        puts "Erreur: Il y n'est un value [a b c]"

        abort
      else
        puts "Vous ne avoir damande moi #{a} a propos #{b} par #{c}."
      end
    end

    def self.nigenkei(a)
      a = a.tr ")", ""

      if a.nil?
        puts "Erreur: Il y n'est un value [a]"

        abort
      else
        puts "Je suis ne un etudiant a propos #{a}."
      end
    end
  end

  #################################################################################
  #                            Deso Yokesavonos Ilepoheto                         #
  #################################################################################
  # This folklore is built around the things like finding the right soap to bathe #
  # the livestock and feeding chickens enough rubies.                             #
  #################################################################################
  class DesoYokesavonosIlepoheto
    def self.soap_color(color)
      color = color.strip

      "Cette savon est #{color}. "
    end

    def self.soap_scent(scent)
      scent = scent.strip

      "C'est aussi un parfum de #{scent}. "
    end

    def self.soap_oil(ov)
      ov = ov.strip

      "Le huile est #{ov}."
    end

    def self.soap_regions(color, scent, oil_variety)
      if color.nil? || scent.nil? || oil_variety.nil?
        puts "Error: Color, Shape, or Oil Variety has not been defined."
      else
        new_color = soap_color(color)
        new_scent = soap_scent(scent)
        new_oil   = soap_oil(oil_variety)

        print [new_color, new_scent, new_oil]

        Obelisk::DataRecycling.obelisk(%Q(cfs :color #{new_color} :shape #{new_shape} :oil_variety #{new_oil}))

        File.open("scripts/soap_trivia.awa", "w") { |f|
          f.puts %Q{(cfs :color #{new_color} :shape #{new_shape} :oil_variety #{new_oil}}
        }
      end

      puts " "
    end

    def self.chicken_gender(g)
      g = g.strip

      "Le poulet est un #{g}."
    end

    def self.chicken_size(s)
      s = s.strip

      "C'est aussi le taille #{s}."
    end

    def self.chicken_weight(w)
      w = w.strip

      "Et finis, c'est poids est #{w}."
    end

    def self.chicken_breed(gender, size, weight)
      if gender.nil? || size.nil? || weight.nil?
        puts "Error: Gender, Shape, or Size has not been defined."
      else
        new_gender = chicken_gender(gender)
        new_size   = chicken_size(size)
        new_weight = chicken_weight(weight)

        print [new_gender, new_size, new_weight]
      end

      puts " "
    end

    def self.gemstone_variety(v)
      v = v.strip

      "Le variete de gemme est #{v}."
    end

    def self.gemstone_size(s)
      s = s.strip

      "Le taille de gemme est #{s}."
    end

    def self.gemstone_weight(w)
      w = w.strip

      "Le poids de gemme est #{w}."
    end

   def self.feed_chicken(variety, size, weight)
      if variety.nil? || size.nil? || weight.nil?
        puts "Error: Color, Shape, or Size has not been defined."
      else
        new_variety = gemstone_variety(variety)
        new_size    = gemstone_size(size)
        new_weight  = gemstone_weight(weight)

        print [new_variety, new_size, new_weight]
      end

      puts " "
    end

    def self.roche_variety(v)
      v = v.strip

      "Le variete de roche est #{v}."
    end

    def self.roche_shape(s)
      s = s.strip

      "Le shape de roche est #{s}."
    end

    def self.roche_size(s)
      s = s.strip

      "Le taille de roche est #{s}."
    end

    def self.roche_weight(w)
      w = w.strip

      "Le poids de roche est #{w}."
    end

    def self.stone_type(variety, shape, size, weight)
      if variety.nil? || shape.nil? || size.nil? || weight.nil?
        puts "Error: Variety, Shape, Size, or Weight has not been defined."
      else
        new_variety = roche_variety(variety)
        new_shape   = roche_shape(shape)
        new_size    = roche_size(size)
        new_weight  = roche_weight(weight)

        print [new_variety, new_shape, new_size, new_weight]
      end

      puts " "
    end

    def self.cat_variety(v)
      v = v.strip

      "Le variete de le chat est #{v}."
    end

    def self.cat_color(s)
      s = s.strip

      "Le shape de le chat est #{s}."
    end

    def self.cat_size(s)
      s = s.strip

      "Le taille de le chat est #{s}."
    end

    def self.cat_weight(w)
      w = w.strip

      "Le poids de le chat est #{w}."
    end

    def self.cat_variety(species, color, size, weight)
      if species.nil? || color.nil? || size.nil? || weight.nil?
        "Error: Species, Color, Size, or Weight has not been defined."
      else
        new_variety = cat_variety(variety)
        new_color   = cat_color(color)
        new_size    = cat_size(size)
        new_weight  = cat_weight(weight)

        print [new_variety, new_color, new_size, new_weight]
      end

      encrireln(" ")
    end

    def self.designate_c_item(selected_item)
      puts selected_item
      puts " is cursed by the dispenser "
    end

    def self.designate_p_item(selected_item)
      puts selected_item
      puts " is vender by "
    end

    def self.designate_dispenser(selected_dispenser)
      puts selected_dispenser
    end

    def self.cursed_status(item, dispenser)
      if item.nil? || dispenser.nil?
        "Error: Item or Dispenser has not been defined."
      else
        LoreGenerator::DesoYokesavonosIlepoheto.designate_item(item)
        LoreGenerator::DesoYokesavonosIlepoheto.designate_dispenser(dispenser)
      end
    end

    def self.purchase_status(item, dispenser)
      if item.nil? || dispenser.nil?
        "Error: Item or Dispenser has not been defined."
      else
        LoreGenerator::DesoYokesavonosIlepoheto.designate_item(item)
        LoreGenerator::DesoYokesavonosIlepoheto.designate_dispenser(dispenser)
      end
    end

    def self.leaf_features(lc, ls, lw)
      "# #{y} #{x} #{z}
(cfs :color #{lc} :size #{ls} :weight #{lw})"
    end

    def self.glass_features(wc, ws, ww)
      "# #{y} #{x} #{z}
(cfs :color #{wc} :size #{ws} :weight #{ww})"
    end

    def self.verrefeuille(*args)
      leaf_color, leaf_size, leaf_weight,
      glass_color, glass_size, glass_weight = args

      datapoints = [leaf_featres(leaf_color, leaf_size, leaf_weight),
                    glass_features(glass_color, glass_size, glass_weight)]

      puts datapoints

      Obelisk::DataRecycling.obelisk_scripts(datapoints[0])
      Obelisk::DataRecycling.obelisk_scripts(datapoints[1])
    end

    #################################################################################
    #                        Experimental: Seasons Fragments                        #
    #################################################################################
    def self.spring(wg, ws, wa)
      "(cfs :grain #{wg} :strength #{ws} :age #{wood_age})"
    end

    def self.summer(aw, ah, ap)
      "(cfs :wavelength #{aw} :height #{ah} :period #{ap})"
    end

    def self.fall(dd, gf, gs)
      "(cfs :dryness #{dd} :fineness #{gravel_fineness} :sparcity #{grass_sparcity})"
    end

    def self.winter(fw, fh, gp)
      "(cfs :wavelength #{fw} :height #{fh} :period #{fp})"
    end

    def self.sfragment(*args)
      wood_grain, wood_strength, wood_age,
      fire_wavelength, fire_height, fire_period,
      dirt_dryness, gravel_fineness, grass_sparcity,
      air_wavelength, air_height, air_period = args

      seasonal_fragments = [spring(wood_grain, wood_strength, wood_age),
                            summer(fire_wavelength, fire_height, fire_period),
                            fall(dirt_dryness, gravel_fineness, grass_sparcity),
                            winter(air_wavelength, air_height, air_period)]

      print seasonal_fragments
      puts " "

      Obelisk::DataRecycling.obelisk_scripts(seasonal_fragments[0])
      Obelisk::DataRecycling.obelisk_scripts(seasonal_fragments[1])
      Obelisk::DataRecycling.obelisk_scripts(seasonal_fragments[2])
      Obelisk::DataRecycling.obelisk_scripts(seasonal_fragments[3])
    end
  end
end

class Filters
  # wane bhineb [ window pane shines brightly ]
  # bat larts [ black cat farts loudly ]
  # wlays qhess [ winona plays chess quietly ]
  # lookshelf parries [ large bookshelf carries pamphlets ]
  # boffee rug [ big coffee mug rests ]
  # brinks silk [ bianca drinks milk shakes ]
  # sright qarkens [ starlight bright darkens quickly ]
  # wat fuman [ werebears eat human flesh ]

  def self.floating_finger(a, b)
    right = [":right_finger", a.split(" ")]
    left  = [":left_finger",  b.split(" ")]

    floating = [":floating_finger", right[1][1], left[1][0]]

    puts "#{floating[0]} #{floating[1]}_#{floating[2]}"
  end

  def self.floating_finger_null(a, b)
    right = [":right_finger", a.split(" ")]
    left  = [":left_finger",  b.split(" ")]

    floating = [":floating_finger", right[1][1], left[1][0]]

    "#{floating[0]} #{floating[1]}_#{floating[2]}"
  end

  def self.spooney(first_word, second_word)
    first_replacement = first_word.split("")
    second_replacement = second_word.split("")

    spooned_first = first_word.tr first_replacement[0], second_replacement[0]
    spooned_second = second_word.tr second_replacement[0], first_replacement[0]

    "#{spooned_first} #{spooned_second}"
  end

  def self.transpile(file_name, file_contents)
    new_file = <<-TRANSPILE
    #{file_contents}
    TRANSPILE

    File.open(file_contents, "w") { |f|
      f.puts new_file
    }
  end

  # The collission between floating fingers and spoonerisms.
  def self.ocasbesce(a, b, c, d) # ocaoh_sbeliskr
    if a.nil?
      puts "Erreur: Il y es ne ocasbesce de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocasbesce de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocasbesce de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocasbesce de [D]."
    end

    Filters.floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.ocasbesce_null(a, b, c, d) # ocaoh_sbeliskr
    if a.nil?
      puts "Erreur: Il y es ne ocasbesce de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocasbesce de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocasbesce de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocasbesce de [D]."
    end

    Filters.floating_finger_null(spooney(a, b), spooney(c, d))
  end

  def self.cana_sunos(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y es ne cana_sunos de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne cana_sunos de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne cana_sunos de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne cana_sunos de [D]."
    end

    floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.ocatfasba(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y es ne ocatfasba de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocatfasba de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocatfasba de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocatfasba de [D]."
    end

    Filters.floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.predict_spoons(*args)
    a, b, c, d,
    e, f, g, h,
    i, j, k, l = args

    first_finger  = floating_finger(spooney(a, b), spooney(c, d))
    second_finger = floating_finger(spooney(e, f), spooney(g, h))
    third_finger  = floating_finger(spooney(i, j), spooney(k, l))

    bytepre(:hallucination_one,  first_finger,
            :hallucination_two, second_finger,
            :hallucination_tre,  third_finger)
  end

  def self.transpile_spoons(*args)
    search_space, file_name, a, b, c, d,
                             e, f, g, h,
                             i, j, k, l = args

    first_finger  = floating_finger(spooney(a, b), spooney(c, d))
    second_finger = floating_finger(spooney(e, f), spooney(g, h))
    third_finger  = floating_finger(spooney(i, j), spooney(k, l))

    Filters.transpile(file_name, "hlim #{search_space} #{first_finger} #{second_finger} #{third_finger}")
  end
end

class MatrixTypes
  macro dmatrice(name, content)
    def {{name}}
      {{content}}
    end
  end

  dmatrice self.level_three(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  dmatrice self.level_three_negative(a, b, c), [[[[a, a], [a, a], [a, a]], [[a, a], [a, a], [a, b]], [[c, a], [b, a], [a, c]]], [[[b, b], [b, b], [b, a]], [[b, b], [b, b], [b, b]], [[c, b], [b, b], [a, c]]], [[[c, c], [c, c], [c, a]], [[c, c], [c, c], [c, b]], [[c, c], [b, c], [a, c]]]]

  dmatrice self.level_six(a, b, c, d, e, f), [[[[a, a, a, a, a, a], [a, a, a, a, a, e], [a, a, a, a, a, b], [a, a, a, a, a, d], [a, a, a, a, a, f], [a, a, a, a, a, c]], [[e, e, e, e, e, a], [e, e, e, e, e, e], [e, e, e, e, e, b], [e, e, e, e, e, d], [e, e, e, e, e, f], [e, e, e, e, e, c]], [[b, b, b, b, b, a], [b, b, b, b, b, e], [b, b, b, b, b, b], [b, b, b, b, b, d], [b, b, b, b, b, f], [b, b, b, b, b, c]], [[d, d, d, d, d, a], [d, d, d, d, d, e], [d, d, d, d, d, b], [d, d, d, d, d, d], [d, d, d, d, d, f], [d, d, d, d, d, c]], [[f, f, f, f, f, a], [f, f, f, f, f, e], [f, f, f, f, f, b], [f, f, f, f, f, d], [f, f, f, f, f, f], [f, f, f, f, f, c]], [[c, c, c, c, c, a], [c, c, c, c, c, e], [c, c, c, c, c, b], [c, c, c, c, c, d], [c, c, c, c, c, f], [c, c, c, c, c, c]]]]

  dmatrice self.level_eg(a1, a2, b1, b2, c1, c2, d1, d2, e1, e2, f1, f2), [[ [ a1, e1, b1, d1, f1, c1 ], [ e1, b1, d1, f1, c1, a1 ], [ b1, d1, f1, c1, a1, e1 ], [ d1, f1, c1, a1, e1, b1 ], [ f1, c1, a1, b1, d1, e1 ], [ c1, a1, e1, b1, d1, f1 ], ], [ [ a2, e2, b2, d2, f2, c2 ], [ e2, b2, d2, f2, c2, a2 ], [ b2, d2, f2, c2, a2, e2 ], [ d2, f2, c2, a2, e2, b2 ], [ f2, c2, a2, b2, d2, e2 ], [ c2, a2, e2, b2, d2, f2 ], ]]

  ## Specialized Models
  dmatrice self.matrix_four(b, a, e, o), [[[[b, a], [b, a], [b, a]], [[b, a], [b, a], [b, e]], [[b, a], [b, a], [b, o]]], [[[b, e], [b, e], [b, a]], [[b, e], [b, e], [b, e]], [[b, e], [b, e], [b, o]]], [[[b, o], [b, o], [b, a]], [[b, o], [b, o], [b, e]], [[b, o], [b, o], [b, o]]]]

  dmatrice self.matrix_five(j, c, a, e, i), [[[[j, c, a], [j, c, a], [j, c, a]], [[j, c, a], [j, c, a], [j, c, e]], [[j, c, a], [j, c, a], [j, c, i]]], [[[j, c, e], [j, c, e], [j, c, a]], [[j, c, e], [j, c, e], [j, c, e]], [[j, c, e], [j, c, e], [j, c, i]]], [[[j, c, i], [j, c, i], [j, c, a]], [[j, c, i], [j, c, i], [j, c, e]], [[j, c, i], [j, c, i], [j, c, i]]]]
end

###################################################################################################
#                                   Dynamic Enemy Stat Allocation                                 #
###################################################################################################
class MetricsOfAnalyticIncrementDiagnostics
  macro stat_display(name, content)
    def {{name}}
      {{content}}
    end
  end

  macro set_enemy_stats(name, content)
    def {{name}}
      {{content}}
    end
  end

  # Assymetric battle counters
  stat_display self.lure_count(lures, character_name), puts "#{character_name} has deceptively mimmicked #{lures} times."
  stat_display self.stun_count(stuns, character_name), puts "#{character_name} has stunned #{stuns} times."
  stat_display self.trap_count(traps, character_name), puts "#{character_name} has trapped #{lures} times."

  # Standard battle counters
  stat_display self.epee_count(epees, character_name), puts "#{character_name} has stabbbed #{epees} times."
  stat_display self.ishi_count(ishis, character_name), puts "#{character_name} has stabbbed #{ishis} times."
  stat_display self.bache_count(baches, character_name), puts "#{character_name} has stabbbed #{baches} times."

  # Dynamically adjusts enemy stats
  set_enemy_stats   enemy_hp(enemy_level, player_hp, percent_increment),  (player_hp * ( player_hp * percent_increment )) * enemy_level
  set_enemy_stats enemy_atk(enemy_level, player_atk, percent_increment), (player_atk * ( player_atk * percent_increment )) * enemy_level
  set_enemy_stats enemy_def(enemy_level, player_def, percent_increment), (player_def * ( player_def * percent_increment )) * enemy_level
end

class SelectorTypes
  macro selector_set(name, content)
    def {{name}}
      {{content}}
    end
  end

  # Basic Selectors
  selector_set self.row1(a, b, c), [a, b, c].sample
  selector_set self.col1(a, b, c), [a, b, c].sample
  selector_set self.arr1(a, b, c), [a, b, c].sample

  # Binary Liminality
  selector_set    self.lim1_selector(a, b),    [a, b].sample

  # Ternary Liminality
  selector_set self.lim2_selector(a, b, c), [a, b, c].sample

  # Basic Two
  selector_set self.row2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.arr2(a, b, c, d, e, f), [a, b, c, d, e, f].sample

  # Edge Cases
  selector_set self.row3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
end

## Inferences are based on five followup questions.
class TreeStructure
  def self.inference(p, *kwargs)
    q = kwargs[0]

    case p
    when -0.0003..0.1250; puts q[0]
    when  0.1260..0.3330; puts q[1]
    when  0.3331..0.5659; puts q[2]
    when  0.5660..0.7500; puts q[3]
    when  0.7501..0.9999; puts q[4]
    else
      " [ I'm not sure the right question to ask. ]"
    end
  end
end

class ReinforcementStructures
  def self.loss
    current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
    current_information = File.read("data/statistics/label/current_information.txt")

    if current_probability > 0.999999999999999999
      current_probability = 0.9 / current_probability
    end
  
    case current_probability
    when -0.003921569000000000..0.287225000000000000
      "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.287225000000000001..0.522225000000000000
      "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.522225000000000001..0.756112500000000000
      "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
    when 0.756112500000000001..0.999999999999999999
      "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

    else
      "The probability is either to low or to large, so I cant determine exactly."
    end
  
    current_probability    = current_probability * 0.95
  
    File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
    File.write("data/statistics/label/current_information.txt",       current_information)
  end

  def self.gain
    current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
    current_information = File.read("data/statistics/label/current_information.txt")

    if current_probability > 0.999999999999999999
      current_probability = 0.9 / current_probability
    end
  
    case current_probability
    when -0.003921569000000000..0.287225000000000000
      "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.287225000000000001..0.522225000000000000
      "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.522225000000000001..0.756112500000000000
      "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
    when 0.756112500000000001..0.999999999999999999
      "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

    else
      "The probability is either to low or to large, so I cant determine exactly."
    end
  
    current_probability    = current_probability + 0.15
  
    File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
    File.write("data/statistics/label/current_information.txt",       current_information)
  end

  def self.dynamic_guillotine_allocation
    l1_reasses = "level one reasses"
    l2_reasses = "level two reasses"
    l3_reasses = "level tre reasses"
    l4_reasses = "level fro reasses"

    reward_model = [
      [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
      [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
      [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
      [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
    ]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

    if    current_reward_structure == l1_reasses;            ReinforcementStructures.loss
    elsif current_reward_structure == l2_reasses; 2.times do ReinforcementStructures.loss end
    elsif current_reward_structure == l3_reasses; 3.times do ReinforcementStructures.loss end
    elsif current_reward_structure == l4_reasses; 4.times do ReinforcementStructures.loss end
    else
      ReinforcementStructures.loss
    end
  end

  def self.dynamic_reward_allocation
    l1_reasses = "level one reasses"
    l2_reasses = "level two reasses"
    l3_reasses = "level tre reasses"
    l4_reasses = "level fro reasses"

    reward_model = [
      [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
      [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
      [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
      [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
    ]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

    if    current_reward_structure == l1_reasses;            ReinforcementStructures.gain
    elsif current_reward_structure == l2_reasses; 2.times do ReinforcementStructures.gain end
    elsif current_reward_structure == l3_reasses; 3.times do ReinforcementStructures.gain end
    elsif current_reward_structure == l4_reasses; 4.times do ReinforcementStructures.gain end
    else
      ReinforcementStructures.gain
    end
  end

  def self.dynamic_mode_switcher
    modes = [
      [["deposit", "deposit"], ["deposit", "extract"]],
      [["extract", "deposit"], ["extract", "extract"]],
    ]
  
    row_options = [0, 1]
    col_options = [0, 1]
    arr_options = [0, 1]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_mode = modes[cur_row][cur_col][cur_arr]

    if    current_mode == "deposit"; ReinforcementStructures.dynamic_reward_allocation
    elsif current_mode == "extract"; ReinforcementStructures.dynamic_guillotine_allocation
    else
      ReinforcementStructures.dynamic_guillotine_allocation
    end
  end
end

def pasi(statement)
  # Checks for letters.
  if    statement == "A"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "B"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "C"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "D"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "E"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "F"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "G"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "H"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "I"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "J"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "K"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "L"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "M"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "N"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "O"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "P"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "R"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "S"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "T"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "U"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "V"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "W"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "X"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "a"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "b"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "c"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "d"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "e"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "f"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "g"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "h"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "i"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "j"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "k"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "l"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "m"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "o"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "p"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "r"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "s"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "t"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "u"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "v"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "w"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "x"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == " "; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Nibaito
  elsif statement ==  "ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "be"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "bi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "bo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "bu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "co"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "cu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "da"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "de"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "di"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "do"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "du"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "fu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "gi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "go"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "gu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "he"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "hi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "hu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ke"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ki"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ko"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ku"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "qu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ta"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "te"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ti"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "to"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "tu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "va"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "vi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "vo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "vu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "we"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "wu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "za"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "ze"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "zi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "zo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "zu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Mitsubaito
  elsif statement == "jca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ece"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ecu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ena"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ene"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "enu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "eve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "evi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "evo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "evu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mwu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pbu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "dnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sgi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sgo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sgu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "smi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "smo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "smu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "snu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "swu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "svi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "svo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "svu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Nibaito Caps
  elsif statement ==  "Ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Be"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Bi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Bo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Bu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Co"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Cu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Da"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "De"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Di"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Do"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Du"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Fu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Gi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Go"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Gu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "He"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Hi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Hu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ke"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ki"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ko"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ku"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Qu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ta"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Te"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ti"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "To"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Tu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Va"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Vi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Vo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Vu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "We"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Wu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Za"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Ze"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Zi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Zo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "Zu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Mitsubaito Caps
  elsif statement == "Jca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Jvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ece"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ecu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ema"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Emu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ena"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Ene"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Enu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Eve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Evi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Evo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Evu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lvi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lvo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Lvu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mha"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mhe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mhi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mho"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mhu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Mwu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Pbu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dcu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dmi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dmo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dmu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Dnu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sca"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sce"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sci"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sco"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfa"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sfu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sga"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sge"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sgi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sgo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sgu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sme"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Smi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Smo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Smu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sna"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sne"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sni"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sno"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Snu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sma"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swe"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Swu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Sve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Svi"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Svo"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Svu"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Custom Morse Code
  elsif statement ==          "."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==         ".."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==        "..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==        "..|"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==       "..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==      "..|.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==     "..|..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==    "..|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==   "..|....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "..|......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|......."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..||......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|||....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..||||...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|||||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..||||||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|||||||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|.|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|.||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|..||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|...||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|..|..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".||.||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "|||.|||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "||.|||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "||...||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Non Latin Characters
  elsif statement == " "
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "::"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "."
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ","
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(")
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q([)
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(])
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "("
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ")"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(=)
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == %Q(;)
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Nombres
  elsif statement == "-9"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-8"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-7"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-6"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-5"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-4"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-3"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-2"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-1"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "0"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "1"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "2"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "3"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "4"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "5"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "6"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "7"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "8"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "9"
    File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

  # Function names
  elsif statement == "enc"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "enclg"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ne"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "mais"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "cette"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "maisette"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sinon"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pgram"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ntupe"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  elsif statement == "(ext)"
    abort

  ## Stack Mananagement
  elsif statement ==     "senc";
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print total_values[total_index].chomp

      total_index = total_index + 1
    end

    print " "
  elsif statement ==     "senclg";
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print total_values[total_index].chomp

      total_index = total_index + 1
    end

    puts " "
  elsif statement == "sccran"
    File.open("data/sstack/sstack.txt", "w") { |f| f.print "\n" }
  elsif statement == "ienc";
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    print total_values.sum
    puts " "
  elsif statement == "ienclg";
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    puts total_values.sum
  elsif statement == "fccran"
    File.open("data/fstack/fstack.txt", "w") { |f| f.print "\n" }
  elsif statement == "fenc"
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    # print LegacyDSL.div(1, total_values.sum)

    a = 1 / total_values.sum

    File.open("data/fstack/fstack.txt", "a") { |f|
      f.puts a
    }
  elsif statement == "fenclg"
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    # puts LegacyDSL.div(1, total_values.sum)

    a = 1 / total_values.sum

    File.open("data/fstack/fstack.txt", "a") { |f|
      f.puts a
    }
  elsif statement == "iccran"
    File.open("data/istack/istack.txt", "w") { |f| print " " }
  elsif statement == "mpx" # mwephexoka, ala phantom stack.
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print "\e[38;2;160;0;0m#{total_values[total_index].chomp}"

      total_index = total_index + 1
    end

    print "\e[38;2;255;255;255m"
  elsif statement == "mpxlg" # mwephexoka, ala phantom stack.
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print "\e[38;2;160;0;0m#{total_values[total_index].chomp}"

      total_index = total_index + 1
    end

    puts "\e[38;2;255;255;255m"
  else
    ####################################################################################################
    #                                      Primary Lisp Interpreter                                    #
    ####################################################################################################
    statement = statement.tr %Q("), %Q()
    statement = statement.tr ")", ""

    statement = statement.split(" ")
    final_token = statement[-1]
    subtoken    = final_token.split("")
      
    size_limit = statement.size.to_i 

    if    statement[0] == "#"
    elsif statement[0] == ";"
    elsif statement[0] == "//"
    elsif statement[0] == "--"
    elsif statement[0] == ""
    elsif statement[0] == "
"
    elsif statement[0] == "(mpx"
      byte_size     = statement[1].to_i

      if    byte_size == 1
        first_phoneme = statement[2]

        standard_string = STRING
        sccran
        #{first_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 2
        first_phoneme  = statement[2]
        second_phoneme = statement[3]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 3
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 4
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 5
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]
        fifth_phoneme  = statement[6]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 6
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]
        fifth_phoneme  = statement[6]
        sixth_phoneme  = statement[7]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 7
        first_phoneme   = statement[2]
        second_phoneme  = statement[3]
        third_phoneme   = statement[4]
        fourth_phoneme  = statement[5]
        fifth_phoneme   = statement[6]
        sixth_phoneme   = statement[7]
        seventh_phoneme = statement[8]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        #{seventh_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 8
        file_name       = statement[1]
        first_phoneme   = statement[2]
        second_phoneme  = statement[3]
        third_phoneme   = statement[4]
        fourth_phoneme  = statement[5]
        fifth_phoneme   = statement[6]
        sixth_phoneme   = statement[7]
        seventh_phoneme = statement[8]
        eighth_phoneme  = statement[9]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        #{seventh_phoneme}
        #{eighth_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 9
        first_phoneme   =  statement[2]
        second_phoneme  =  statement[3]
        third_phoneme   =  statement[4]
        fourth_phoneme  =  statement[5]
        fifth_phoneme   =  statement[6]
        sixth_phoneme   =  statement[7]
        seventh_phoneme =  statement[8]
        eighth_phoneme  =  statement[9]
        nineth_phoneme  = statement[10]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        #{seventh_phoneme}
        #{eighth_phoneme}
        #{nineth_phoneme}
        mpxlg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      else
        puts "Erreur: Il y n'est un bien size de baito."
      end
    elsif statement[0] == "(enco"
      byte_size     = statement[1].to_i

      if    byte_size == 1
        first_phoneme = statement[2]

        standard_string = STRING
        sccran
        #{first_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 2
        first_phoneme  = statement[2]
        second_phoneme = statement[3]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 3
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 4
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 5
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]
        fifth_phoneme  = statement[6]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 6
        first_phoneme  = statement[2]
        second_phoneme = statement[3]
        third_phoneme  = statement[4]
        fourth_phoneme = statement[5]
        fifth_phoneme  = statement[6]
        sixth_phoneme  = statement[7]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 7
        first_phoneme   = statement[2]
        second_phoneme  = statement[3]
        third_phoneme   = statement[4]
        fourth_phoneme  = statement[5]
        fifth_phoneme   = statement[6]
        sixth_phoneme   = statement[7]
        seventh_phoneme = statement[8]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        #{seventh_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 8
        file_name       = statement[1]
        first_phoneme   = statement[2]
        second_phoneme  = statement[3]
        third_phoneme   = statement[4]
        fourth_phoneme  = statement[5]
        fifth_phoneme   = statement[6]
        sixth_phoneme   = statement[7]
        seventh_phoneme = statement[8]
        eighth_phoneme  = statement[9]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        #{seventh_phoneme}
        #{eighth_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }
      elsif byte_size == 9
        first_phoneme   =  statement[2]
        second_phoneme  =  statement[3]
        third_phoneme   =  statement[4]
        fourth_phoneme  =  statement[5]
        fifth_phoneme   =  statement[6]
        sixth_phoneme   =  statement[7]
        seventh_phoneme =  statement[8]
        eighth_phoneme  =  statement[9]
        nineth_phoneme  = statement[10]

        standard_string = STRING
        sccran
        #{first_phoneme}
        #{second_phoneme}
        #{third_phoneme}
        #{fourth_phoneme}
        #{fifth_phoneme}
        #{sixth_phoneme}
        #{seventh_phoneme}
        #{eighth_phoneme}
        #{nineth_phoneme}
        enclg
        sccran
        STRING

        File.open(file_name, "w") { |f|
          f.puts standard_string
        }

      ######################################################################################
      ######################################################################################
      elsif statement[0] == "(bajong_de_porte"
        port_number = statement[1].tr ")", ""
        port_number = port_number.to_i

        NibaitoBajongestion::ServerPorts.port_number(port_number)
      elsif statement[0] == "(cretarepo"
        repo_name        = statement[1]
        main_name        = statement[2]
        branch_directory = statement[3]

        update_folder    = statement[4].tr ")", ""

        NibaitoBajongestion::Bajoneuf.create_repo(repo_name, main_name, branch_directory, update_folder)
      elsif statement[0] == "(courante_annuaire"
        dir_name = statement[1].tr ")", ""

        NibaitoBajongestion::CourantAnnuaire.create_directory(dir_name)
      elsif statement[0] == "(creta_courant"
        dir_name         = statement[1]
        file_name        = statement[2]
        initial_contents = statement[3].tr ")", ""

        NibaitoBajongestion::CourantAnnuaire.create_repo_courant(dir_name, file_name, initial_contents)

      elsif statement[0] == "(cretaferque"
        dir_name = statement[1].tr ")", ""

        NibaitoBajongestion::Biferquer.create_branch(dir_name)
      elsif statement[0] == "(cretaprincipale"
        dir_name         = statement[1]
        file_name        = statement[2]
        initial_contents = statement[3].tr ")", ""

        NibaitoBajongestion::Biferquer.create_initial_main(dir_name, file_name, initial_contents)
      elsif statement[0] == "(cbiferque"
        dir_name         = statement[1]
        file_name        = statement[2]
        initial_contents = statement[3].tr ")", ""

        NibaitoBajongestion::Biferquer.create_branch_repo(dir_name, file_name, initial_contents)

      ######################################################################################
      #                              Taboos: Bad Code Isolation                            #
      ######################################################################################
      # Version management specializing in isolating and archiving ambiguous, broken, or   #
      # excessively personal source code.                                                  #
      ######################################################################################
      elsif statement[0] == "(tab_timeline"
        timeline_name = statement[1]
        dirname       = statement[2]
        filename      = statement[3]
        file_content  = statement[4].tr ")", ""

        NibaitoBajongestion::Tabuma.create_timeline(timeline_name, dirname, filename, file_content)
      elsif statement[0] == "(copy_taboo"
        taboo_file = statement[1]
        destination  = statement[4].tr ")", ""

        NibaitoBajongestion::Tabuma.copy_taboo(taboo_file, destination)
      #elsif statement[0] == "(arch_taboo"
      #  taboo_name = statement[1]
      #  taboo_name = statement[2]
      #  .tr ")", ""

      #  NibaitoBajongestion::Tabuma.archive_taboo(taboo_name, taboo_name, taboo_update)
      #elsif statement[0] == "(cambigue"
      #  NibaitoBajongestion::Tabuvagu.copy_ambiguous(ambiguous_file, destination)
      #elsif statement[0] == "(check_ambiguous_file"
      #  NibaitoBajongestion::Tabuvagu.check_file(ambiguous_file, destination)
      #elsif statement[0] == "(copy_broken_feature"
      #  NibaitoBajongestion::Norovagu.copy_broken_feature(broken_feature, destination)
      #elsif statement[0] == "(check_broken_feature"
      #  NibaitoBajongestion::Norovagu.check_file(broken_feature, destination)
      #elsif statement[0] == "(copy_dossier"
      #  NibaitoBajongestion::Omevague.copy_dossier(personal_information, destination)
      #elsif statement[0] == "(check_dossier"
      #  NibaitoBajongestion::Omevague.check_file(personal_information, destination)

      ######################################################################################
      #                                   Nibaito Language                                 #
      ######################################################################################
      elsif statement[0] == "(enc"
        NibaitoLanguage::SuccessorDSL::PrintingText.encrire(statement[1])
      elsif statement[0] == "(enclg"
        NibaitoLanguage::SuccessorDSL::PrintingText.encrireln(statement[1])
      elsif statement[0] == "(nema"
        NibaitoLanguage::SuccessorDSL::PrintingText.ne2(statement[1], statement[2])

        NibaitoLanguage::SuccessorDSL::PrintingText.mais2(statement[3])
      elsif statement[0] == "(cemase"
        NibaitoLanguage::SuccessorDSL::PrintingText.cette2(statement[1], statement[2])

        NibaitoLanguage::SuccessorDSL::PrintingText.maisette2(statement[3], statement[4])

        NibaitoLanguage::SuccessorDSL::PrintingText.sinon2(statement[5], statement[6], statement[7], statement[8])
      elsif statement[0] == "(osv"
        NibaitoLanguage::SuccessorDSL::PrintingText.osv2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(sov"
        NibaitoLanguage::SuccessorDSL::PrintingText.sov2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(vos"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(vso"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(l2"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2])
      elsif statement[0] == "(l3"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(l4"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2],
                                                         statement[3], statement[4])
      elsif statement[0] == "(l5"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2],
                                                         statement[3], statement[4],
                                                                       statement[5])
      elsif statement[0] == "(l6"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2],
                                                         statement[3], statement[4],
                                                          statement[5], statement[6])
      elsif statement[0] == "(l7"
        NibaitoLanguage::SuccessorDSL::PrintingText.vos2(statement[1], statement[2],
                                                         statement[3], statement[4],
                                                         statement[5], statement[6],
                                                                       statement[7])
      elsif statement[0] == "(pgramo"
        NibaitoLanguage::SuccessorDSL::PrintingText.pgramo2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(pgrams"
        NibaitoLanguage::SuccessorDSL::PrintingText.pgrams2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(pgramv"
        NibaitoLanguage::SuccessorDSL::PrintingText.pgramv2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(ntupeo"
        NibaitoLanguage::SuccessorDSL::PrintingText.ntupeo2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(ntupes"
        NibaitoLanguage::SuccessorDSL::PrintingText.ntupev2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(ntupev"
        NibaitoLanguage::SuccessorDSL::PrintingText.ntupes2(statement[1], statement[2], statement[3])
      elsif statement[0] == "(add"
        NibaitoLanguage::SuccessorDSL::PrintingText.add1_2(statement[1].to_i, statement[2].to_i)
      elsif statement[0] == "(sub"
        NibaitoLanguage::SuccessorDSL::PrintingText.sub1_2(statement[1].to_i, statement[2].to_i)
      elsif statement[0] == "(div"
        NibaitoLanguage::SuccessorDSL::PrintingText.div1_2(statement[1].to_i, statement[2].to_i)
      elsif statement[0] == "(mul"
        NibaitoLanguage::SuccessorDSL::PrintingText.mul1_2(statement[1].to_i, statement[2].to_i)
      elsif statement[0] == "(mod"
        NibaitoLanguage::SuccessorDSL::PrintingText.mod1_2(statement[1].to_i, statement[2].to_i)

      ######################################################################################
      #                                   Complex Mathematics                              #
      ######################################################################################
      elsif statement[0] == "(expo"
        NibaitoLanguage::SuccessorDSL::PrintingText.expo2(statement[1].to_i, statement[2].to_i)
      elsif statement[0] == "(gcb"
        NibaitoLanguage::SuccessorDSL::PrintingText.gcb2(statement[1].to_i)
      elsif statement[0] == "(gcc"
        NibaitoLanguage::SuccessorDSL::PrintingText.gcc2(statement[1].to_i, statement[2].to_i)
      elsif statement[0] == "(cvo"
        NibaitoLanguage::SuccessorDSL::PrintingText.gcc2(statement[1].to_f, statement[2].to_i)

      ######################################################################################
      #                             French Terms That Might Change                         #
      ######################################################################################
      elsif statement[0] == "(flaner"
        NibaitoLanguage::SuccessorDSL::FrenchLanguage.flaner(statement[1])
      elsif statement[0] == "(buisaut"
        NibaitoLanguage::SuccessorDSL::FrenchLanguage.buisaut(statement[1], statement[2])
      elsif statement[0] == "(cgrace"
        NibaitoLanguage::SuccessorDSL::FrenchLanguage.coup_de_grace(statement[1], statement[2])
      elsif statement[0] == "(avide"
        NibaitoLanguage::SuccessorDSL::FrenchLanguage.appel_du_vide(statement[1], statement[2])

      ######################################################################################
      #                            Conlang Terms That Might Change                         #
      ######################################################################################
      elsif statement[0] == "(ewada"
        NibaitoLanguage::SuccessorDSL::FrenchLanguage.entreintiwadano(statement[1], statement[2])
      elsif statement[0] == "(mrnu"
        NibaitoLanguage::SuccessorDSL::FrenchLanguage.morsurenekku(statement[1], statement[2])
      elsif statement[0] == "(bke"
        NibaitoLanguage::SuccessorDSL::FrenchLanguage.busokaijoplege(statement[1], statement[2])

      ######################################################################################
      #                                   Samu Activities                                  #
      ######################################################################################
      elsif statement[0] ==      "(samu_objetf"
      elsif statement[0] ==      "(samu_objetv"
      elsif statement[0] ==      "(samu_objetc"
      elsif statement[0] ==      "(samu_sujetm"
      elsif statement[0] ==      "(samu_sujett"
      elsif statement[0] ==      "(samu_sujeti"
      elsif statement[0] ==      "(samu_sujete"
      elsif statement[0] ==      "(samu_sujetn"
      elsif statement[0] ==       "(samu_verbm"
      elsif statement[0] ==       "(samu_verbc"
      elsif statement[0] ==     "(samu_express"
      elsif statement[0] ==      "(samu_assert"
      elsif statement[0] ==         "(samu_vos"
      elsif statement[0] ==         "(samu_osv"
      elsif statement[0] ==         "(samu_ovs"
      elsif statement[0] ==         "(samu_sov"
      elsif statement[0] ==    "(samu_wheelpit"
      elsif statement[0] ==  "(samu_guillotine"
      elsif statement[0] ==     "(samu_analyze"
      elsif statement[0] ==        "(samu_java"
      elsif statement[0] ==       "(samu_drink"
      elsif statement[0] ==        "(samu_food"
      elsif statement[0] ==     "(samu_package"
      elsif statement[0] ==     "(samu_lunette"

      ######################################################################################
      #                                     Hikasu Activities                              #
      ######################################################################################
      elsif statement[0] ==     "(hikasu_objetf"
      elsif statement[0] ==     "(hikasu_objetv"
      elsif statement[0] ==     "(hikasu_objetc"
      elsif statement[0] ==     "(hikasu_sujetm"
      elsif statement[0] ==     "(hikasu_sujett"
      elsif statement[0] ==     "(hikasu_sujeti"
      elsif statement[0] ==     "(hikasu_sujete"
      elsif statement[0] ==     "(hikasu_sujetn"
      elsif statement[0] ==      "(hikasu_verbm"
      elsif statement[0] ==      "(hikasu_verbc"
      elsif statement[0] ==    "(hikasu_express"
      elsif statement[0] ==     "(hikasu_assert"
      elsif statement[0] ==        "(hikasu_vos"
      elsif statement[0] ==        "(hikasu_osv"
      elsif statement[0] ==        "(hikasu_ovs"
      elsif statement[0] ==        "(hikasu_sov"
      elsif statement[0] ==   "(hikasu_wheelpit"
      elsif statement[0] == "(hikasu_guillotine"
      elsif statement[0] ==    "(hikasu_analyze"
      elsif statement[0] ==       "(hikasu_java"
      elsif statement[0] ==      "(hikasu_drink"
      elsif statement[0] ==       "(hikasu_food"
      elsif statement[0] ==    "(hikasu_package"
      elsif statement[0] ==    "(hikasu_lunette"

      ######################################################################################
      #                                      Sanu Activities                               #
      ######################################################################################
      elsif statement[0] ==     "(sanu_objetf"
      elsif statement[0] ==     "(sanu_objetv"
      elsif statement[0] ==     "(sanu_objetc"
      elsif statement[0] ==     "(sanu_sujetm"
      elsif statement[0] ==     "(sanu_sujett"
      elsif statement[0] ==     "(sanu_sujeti"
      elsif statement[0] ==     "(sanu_sujete"
      elsif statement[0] ==     "(sanu_sujetn"
      elsif statement[0] ==      "(sanu_verbm"
      elsif statement[0] ==      "(sanu_verbc"
      elsif statement[0] ==    "(sanu_express"
      elsif statement[0] ==     "(sanu_assert"
      elsif statement[0] ==        "(sanu_vos"
      elsif statement[0] ==        "(sanu_osv"
      elsif statement[0] ==        "(sanu_ovs"
      elsif statement[0] ==        "(sanu_sov"
      elsif statement[0] ==   "(sanu_wheelpit"
      elsif statement[0] == "(sanu_guillotine"
      elsif statement[0] ==    "(sanu_analyze"
      elsif statement[0] ==       "(sanu_java"
      elsif statement[0] ==      "(sanu_drink"
      elsif statement[0] ==       "(sanu_food"
      elsif statement[0] ==    "(sanu_package"
      elsif statement[0] ==    "(sanu_lunette"

      ######################################################################################
      #                                      Sanu Activities                               #
      ######################################################################################
      elsif statement[0] ==     "(sanu_objetf"
      elsif statement[0] ==     "(sanu_objetv"
      elsif statement[0] ==     "(sanu_objetc"
      elsif statement[0] ==     "(sanu_sujetm"
      elsif statement[0] ==     "(sanu_sujett"
      elsif statement[0] ==     "(sanu_sujeti"
      elsif statement[0] ==     "(sanu_sujete"
      elsif statement[0] ==     "(sanu_sujetn"
      elsif statement[0] ==      "(sanu_verbm"
      elsif statement[0] ==      "(sanu_verbc"
      elsif statement[0] ==    "(sanu_express"
      elsif statement[0] ==     "(sanu_assert"
      elsif statement[0] ==        "(sanu_vos"
      elsif statement[0] ==        "(sanu_osv"
      elsif statement[0] ==        "(sanu_ovs"
      elsif statement[0] ==        "(sanu_sov"
      elsif statement[0] ==   "(sanu_wheelpit"
      elsif statement[0] == "(sanu_guillotine"
      elsif statement[0] ==    "(sanu_analyze"
      elsif statement[0] ==       "(sanu_java"
      elsif statement[0] ==      "(sanu_drink"
      elsif statement[0] ==       "(sanu_food"
      elsif statement[0] ==    "(sanu_package"
      elsif statement[0] ==    "(sanu_lunette"

      ######################################################################################
      #                                     Senpu Activities                               #
      ######################################################################################
      elsif statement[0] ==     "(senpu_objetf"
      elsif statement[0] ==     "(senpu_objetv"
      elsif statement[0] ==     "(senpu_objetc"
      elsif statement[0] ==     "(senpu_sujetm"
      elsif statement[0] ==     "(senpu_sujett"
      elsif statement[0] ==     "(senpu_sujeti"
      elsif statement[0] ==     "(senpu_sujete"
      elsif statement[0] ==     "(senpu_sujetn"
      elsif statement[0] ==      "(senpu_verbm"
      elsif statement[0] ==      "(senpu_verbc"
      elsif statement[0] ==    "(senpu_express"
      elsif statement[0] ==     "(senpu_assert"
      elsif statement[0] ==        "(senpu_vos"
      elsif statement[0] ==        "(senpu_osv"
      elsif statement[0] ==        "(senpu_ovs"
      elsif statement[0] ==        "(senpu_sov"
      elsif statement[0] ==   "(senpu_wheelpit"
      elsif statement[0] == "(senpu_guillotine"
      elsif statement[0] ==    "(senpu_analyze"
      elsif statement[0] ==       "(senpu_java"
      elsif statement[0] ==      "(senpu_drink"
      elsif statement[0] ==       "(senpu_food"
      elsif statement[0] ==    "(senpu_package"
      elsif statement[0] ==    "(senpu_lunette"

      ######################################################################################
      #                                     Chanu Activities                               #
      ######################################################################################
      elsif statement[0] ==     "(chanu_objetf"
      elsif statement[0] ==     "(chanu_objetv"
      elsif statement[0] ==     "(chanu_objetc"
      elsif statement[0] ==     "(chanu_sujetm"
      elsif statement[0] ==     "(chanu_sujett"
      elsif statement[0] ==     "(chanu_sujeti"
      elsif statement[0] ==     "(chanu_sujete"
      elsif statement[0] ==     "(chanu_sujetn"
      elsif statement[0] ==      "(chanu_verbm"
      elsif statement[0] ==      "(chanu_verbc"
      elsif statement[0] ==    "(chanu_express"
      elsif statement[0] ==     "(chanu_assert"
      elsif statement[0] ==        "(chanu_vos"
      elsif statement[0] ==        "(chanu_osv"
      elsif statement[0] ==        "(chanu_ovs"
      elsif statement[0] ==        "(chanu_sov"
      elsif statement[0] ==   "(chanu_wheelpit"
      elsif statement[0] == "(chanu_guillotine"
      elsif statement[0] ==    "(chanu_analyze"
      elsif statement[0] ==       "(chanu_java"
      elsif statement[0] ==      "(chanu_drink"
      elsif statement[0] ==       "(chanu_food"
      elsif statement[0] ==    "(chanu_package"
      elsif statement[0] ==    "(chanu_lunette"

      ######################################################################################
      #                                     Sama Activities                                #
      ######################################################################################
      elsif statement[0] ==     "(sama_objetf"
      elsif statement[0] ==     "(sama_objetv"
      elsif statement[0] ==     "(sama_objetc"
      elsif statement[0] ==     "(sama_sujetm"
      elsif statement[0] ==     "(sama_sujett"
      elsif statement[0] ==     "(sama_sujeti"
      elsif statement[0] ==     "(sama_sujete"
      elsif statement[0] ==     "(sama_sujetn"
      elsif statement[0] ==      "(sama_verbm"
      elsif statement[0] ==      "(sama_verbc"
      elsif statement[0] ==    "(sama_express"
      elsif statement[0] ==     "(sama_assert"
      elsif statement[0] ==        "(sama_vos"
      elsif statement[0] ==        "(sama_osv"
      elsif statement[0] ==        "(sama_ovs"
      elsif statement[0] ==        "(sama_sov"
      elsif statement[0] ==   "(sama_wheelpit"
      elsif statement[0] == "(sama_guillotine"
      elsif statement[0] ==    "(sama_analyze"
      elsif statement[0] ==       "(sama_java"
      elsif statement[0] ==      "(sama_drink"
      elsif statement[0] ==       "(sama_food"
      elsif statement[0] ==    "(sama_package"
      elsif statement[0] ==    "(sama_lunette"

      ######################################################################################
      #                                    Hikasa Activities                               #
      ######################################################################################
      elsif statement[0] ==     "(hikasa_objetf"
      elsif statement[0] ==     "(hikasa_objetv"
      elsif statement[0] ==     "(hikasa_objetc"
      elsif statement[0] ==     "(hikasa_sujetm"
      elsif statement[0] ==     "(hikasa_sujett"
      elsif statement[0] ==     "(hikasa_sujeti"
      elsif statement[0] ==     "(hikasa_sujete"
      elsif statement[0] ==     "(hikasa_sujetn"
      elsif statement[0] ==      "(hikasa_verbm"
      elsif statement[0] ==      "(hikasa_verbc"
      elsif statement[0] ==    "(hikasa_express"
      elsif statement[0] ==     "(hikasa_assert"
      elsif statement[0] ==        "(hikasa_vos"
      elsif statement[0] ==        "(hikasa_osv"
      elsif statement[0] ==        "(hikasa_ovs"
      elsif statement[0] ==        "(hikasa_sov"
      elsif statement[0] ==   "(hikasa_wheelpit"
      elsif statement[0] == "(hikasa_guillotine"
      elsif statement[0] ==    "(hikasa_analyze"
      elsif statement[0] ==       "(hikasa_java"
      elsif statement[0] ==      "(hikasa_drink"
      elsif statement[0] ==       "(hikasa_food"
      elsif statement[0] ==    "(hikasa_package"
      elsif statement[0] ==    "(hikasa_lunette"

      ######################################################################################
      #                                     Sana Activities                                #
      ######################################################################################
      elsif statement[0] ==     "(sana_objetf"
      elsif statement[0] ==     "(sana_objetv"
      elsif statement[0] ==     "(sana_objetc"
      elsif statement[0] ==     "(sana_sujetm"
      elsif statement[0] ==     "(sana_sujett"
      elsif statement[0] ==     "(sana_sujeti"
      elsif statement[0] ==     "(sana_sujete"
      elsif statement[0] ==     "(sana_sujetn"
      elsif statement[0] ==      "(sana_verbm"
      elsif statement[0] ==      "(sana_verbc"
      elsif statement[0] ==    "(sana_express"
      elsif statement[0] ==     "(sana_assert"
      elsif statement[0] ==        "(sana_vos"
      elsif statement[0] ==        "(sana_osv"
      elsif statement[0] ==        "(sana_ovs"
      elsif statement[0] ==        "(sana_sov"
      elsif statement[0] ==   "(sana_wheelpit"
      elsif statement[0] == "(sana_guillotine"
      elsif statement[0] ==    "(sana_analyze"
      elsif statement[0] ==       "(sana_java"
      elsif statement[0] ==      "(sana_drink"
      elsif statement[0] ==       "(sana_food"
      elsif statement[0] ==    "(sana_package"
      elsif statement[0] ==    "(sana_lunette"

      ######################################################################################
      #                                    Sempa Activities                                #
      ######################################################################################
      elsif statement[0] ==     "(sempa_objetf"
      elsif statement[0] ==     "(sempa_objetv"
      elsif statement[0] ==     "(sempa_objetc"
      elsif statement[0] ==     "(sempa_sujetm"
      elsif statement[0] ==     "(sempa_sujett"
      elsif statement[0] ==     "(sempa_sujeti"
      elsif statement[0] ==     "(sempa_sujete"
      elsif statement[0] ==     "(sempa_sujetn"
      elsif statement[0] ==      "(sempa_verbm"
      elsif statement[0] ==      "(sempa_verbc"
      elsif statement[0] ==    "(sempa_express"
      elsif statement[0] ==     "(sempa_assert"
      elsif statement[0] ==        "(sempa_vos"
      elsif statement[0] ==        "(sempa_osv"
      elsif statement[0] ==        "(sempa_ovs"
      elsif statement[0] ==        "(sempa_sov"
      elsif statement[0] ==   "(sempa_wheelpit"
      elsif statement[0] == "(sempa_guillotine"
      elsif statement[0] ==    "(sempa_analyze"
      elsif statement[0] ==       "(sempa_java"
      elsif statement[0] ==      "(sempa_drink"
      elsif statement[0] ==       "(sempa_food"
      elsif statement[0] ==    "(sempa_package"
      elsif statement[0] ==    "(sempa_lunette"

      ######################################################################################
      #                                    Chana Activities                                #
      ######################################################################################
      elsif statement[0] ==     "(chana_objetf"
      elsif statement[0] ==     "(chana_objetv"
      elsif statement[0] ==     "(chana_objetc"
      elsif statement[0] ==     "(chana_sujetm"
      elsif statement[0] ==     "(chana_sujett"
      elsif statement[0] ==     "(chana_sujeti"
      elsif statement[0] ==     "(chana_sujete"
      elsif statement[0] ==     "(chana_sujetn"
      elsif statement[0] ==      "(chana_verbm"
      elsif statement[0] ==      "(chana_verbc"
      elsif statement[0] ==    "(chana_express"
      elsif statement[0] ==     "(chana_assert"
      elsif statement[0] ==        "(chana_vos"
      elsif statement[0] ==        "(chana_osv"
      elsif statement[0] ==        "(chana_ovs"
      elsif statement[0] ==        "(chana_sov"
      elsif statement[0] ==   "(chana_wheelpit"
      elsif statement[0] == "(chana_guillotine"
      elsif statement[0] ==    "(chana_analyze"
      elsif statement[0] ==       "(chana_java"
      elsif statement[0] ==      "(chana_drink"
      elsif statement[0] ==       "(chana_food"
      elsif statement[0] ==    "(chana_package"
      elsif statement[0] ==    "(chana_lunette"

      ######################################################################################
      #                                    Samos Activities                                #
      ######################################################################################
      elsif statement[0] ==     "(samos_objetf"
      elsif statement[0] ==     "(samos_objetv"
      elsif statement[0] ==     "(samos_objetc"
      elsif statement[0] ==     "(samos_sujetm"
      elsif statement[0] ==     "(samos_sujett"
      elsif statement[0] ==     "(samos_sujeti"
      elsif statement[0] ==     "(samos_sujete"
      elsif statement[0] ==     "(samos_sujetn"
      elsif statement[0] ==      "(samos_verbm"
      elsif statement[0] ==      "(samos_verbc"
      elsif statement[0] ==    "(samos_express"
      elsif statement[0] ==     "(samos_assert"
      elsif statement[0] ==        "(samos_vos"
      elsif statement[0] ==        "(samos_osv"
      elsif statement[0] ==        "(samos_ovs"
      elsif statement[0] ==        "(samos_sov"
      elsif statement[0] ==   "(samos_wheelpit"
      elsif statement[0] == "(samos_guillotine"
      elsif statement[0] ==    "(samos_analyze"
      elsif statement[0] ==       "(samos_java"
      elsif statement[0] ==      "(samos_drink"
      elsif statement[0] ==       "(samos_food"
      elsif statement[0] ==    "(samos_package"
      elsif statement[0] ==    "(samos_lunette"

      ######################################################################################
      #                                    Hikaso Activities                               #
      ######################################################################################
      elsif statement[0] ==     "(hikaos_objetf"
      elsif statement[0] ==     "(hikaos_objetv"
      elsif statement[0] ==     "(hikaos_objetc"
      elsif statement[0] ==     "(hikaos_sujetm"
      elsif statement[0] ==     "(hikaos_sujett"
      elsif statement[0] ==     "(hikaos_sujeti"
      elsif statement[0] ==     "(hikaos_sujete"
      elsif statement[0] ==     "(hikaos_sujetn"
      elsif statement[0] ==      "(hikaos_verbm"
      elsif statement[0] ==      "(hikaos_verbc"
      elsif statement[0] ==    "(hikaos_express"
      elsif statement[0] ==     "(hikaos_assert"
      elsif statement[0] ==        "(hikaos_vos"
      elsif statement[0] ==        "(hikaos_osv"
      elsif statement[0] ==        "(hikaos_ovs"
      elsif statement[0] ==        "(hikaos_sov"
      elsif statement[0] ==   "(hikaos_wheelpit"
      elsif statement[0] == "(hikaos_guillotine"
      elsif statement[0] ==    "(hikaos_analyze"
      elsif statement[0] ==       "(hikaos_java"
      elsif statement[0] ==      "(hikaos_drink"
      elsif statement[0] ==       "(hikaos_food"
      elsif statement[0] ==    "(hikaos_package"
      elsif statement[0] ==    "(hikaos_lunette"

      ######################################################################################
      #                                     Sanos Activities                               #
      ######################################################################################
      elsif statement[0] ==     "(sanos_objetf"
      elsif statement[0] ==     "(sanos_objetv"
      elsif statement[0] ==     "(sanos_objetc"
      elsif statement[0] ==     "(sanos_sujetm"
      elsif statement[0] ==     "(sanos_sujett"
      elsif statement[0] ==     "(sanos_sujeti"
      elsif statement[0] ==     "(sanos_sujete"
      elsif statement[0] ==     "(sanos_sujetn"
      elsif statement[0] ==      "(sanos_verbm"
      elsif statement[0] ==      "(sanos_verbc"
      elsif statement[0] ==    "(sanos_express"
      elsif statement[0] ==     "(sanos_assert"
      elsif statement[0] ==        "(sanos_vos"
      elsif statement[0] ==        "(sanos_osv"
      elsif statement[0] ==        "(sanos_ovs"
      elsif statement[0] ==        "(sanos_sov"
      elsif statement[0] ==   "(sanos_wheelpit" # board cockpit
      elsif statement[0] == "(sanos_guillotine" # execute enemies
      elsif statement[0] ==    "(sanos_analyze" # analyze logistics
      elsif statement[0] ==       "(sanos_java" # delivery coffee
      elsif statement[0] ==      "(sanos_drink" # drink coffee
      elsif statement[0] ==       "(sanos_food" # eat food
      elsif statement[0] ==    "(sanos_package" # delivery package
      elsif statement[0] ==    "(sanos_lunette" # sacrifice self for greater mission success
      else
        puts "Erreur: Il y n'est un bien size de baito."
      end
    else
      "Error: No such function."
    end
  end
end
