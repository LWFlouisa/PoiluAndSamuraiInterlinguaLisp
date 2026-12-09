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

module Nehangyaku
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

############################################################################################
#                                  Obelisk Data Recycling                                  #
############################################################################################
# This allows for self-optimizing source code execution. The trick was figuring out how to #
# get this to work for a bytecode interpreter.                                             #
############################################################################################
module Obelisk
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

  class ObeliskNibaito
    def self.nibaito_script(statement)
      ## Nibaito
      if    statement ==  "ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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
      elsif statement == "Lva"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "Lve"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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

        print LegacyDSL.div(1, total_values.sum)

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

        puts LegacyDSL.div(1, total_values.sum)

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
        statement = statement.tr ")", %Q()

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
        elsif statement[0] == "(shg" # sangehommage
          input = statement[1]

          File.open("data/player/player_input/input.txt", "w") { |f|
            f.puts
          }
        elsif statement[0] == "(add"
          num1 = statement[1].to_i

          num2 = statement[2].tr ")", ""
          num2 = num2.to_i

          LegacyDSL.add(num1, num2)
        elsif statement[0] == "(sub"
          num1 = statement[1].to_i

          num2 = statement[2].tr ")", ""
          num2 = num2.to_i

          LegacyDSL.sub(num1, num2)
        elsif statement[0] == "(mul"
          num1 = statement[1].to_i

          num2 = statement[2].tr ")", ""
          num2 = num2.to_i

          LegacyDSL.mul(num1, num2)
        elsif statement[0] == "(div"
          num1 = statement[1].to_i

          num2 = statement[2].tr ")", ""
          num2 = num2.to_i

          LegacyDSL.div(num1, num2)
        elsif statement[0] == "(mod"
          num1 = statement[1].to_i

          num2 = statement[2].tr ")", ""
          num2 = num2.to_i

          LegacyDSL.mod(num1, num2)
        elsif statement[0] == "(expo"
          num1 = statement[1].to_i

          num2 = statement[2].tr ")", ""
          num2 = num2.to_i

          LegacyDSL.expo(num1, num2)

        elsif statement[0] == "(gcb"
          num1 = statement[1].tr ")", ""
          num1 = num1.to_i

          LegacyDSL.gcb(num1)
        elsif statement[0] == "(gcc"
          num1 = statement[1].to_i

          num2 = statement[2].tr ")", ""
          num2 = num2.to_i

          LegacyDSL.gcc(num1, num2)
        elsif statement[0] == "(cvo"
          probability = statement[1].to_i

          from_one = statement[2].tr ")", ""
          from_one = from_one.to_i

          LegacyDSL.cvo(probability, from_one)

        elsif statement[0] == "(gnu1"
          file_name = statement[1]
          iv        = statement[2].tr ")", ""

          EmpilationCommandStructure.gnu1(file_name, iv)

        elsif statement[0] == "(gnu2"
          file_name = statement[1]
          iv        = statement[2].tr ")", ""

          EmpilationCommandStructure.gnu2(file_name, iv)
        elsif statement[0] == "(mpx"
          exact_bytes = statement[1].to_i

          if    exact_bytes == 1
            file_name     = statement[2]
            first_phoneme = statement[3].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts "mpx"
            }
          elsif exact_bytes == 2
            file_name      = statement[2]

            first_phoneme  = statement[3]
            second_phoneme = statement[4].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts "mpx"
            }
          elsif exact_bytes == 3
            file_name      = statement[2]

            first_phoneme  = statement[3]
            second_phoneme = statement[4]
            third_phoneme  = statement[5].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts third_phoneme
              f.puts "mpx"
            } 
          elsif exact_bytes == 4
            file_name      = statement[2]

            first_phoneme  = statement[3]
            second_phoneme = statement[4]
            third_phoneme  = statement[4]
            fourth_phoneme = statement[5].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts third_phoneme
              f.puts fourth_phoneme
              f.puts "mpx"
            }
          elsif exact_bytes == 5
            file_name      = statement[2]

            first_phoneme  = statement[3]
            second_phoneme = statement[4]
            third_phoneme  = statement[4]
            fourth_phoneme = statement[5]
            fifth_phoneme  = statement[6].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts third_phoneme
              f.puts fourth_phoneme
              f.puts fifth_phoneme
              f.puts "mpx"
            }
          elsif exact_bytes == 6
            file_name      = statement[2]

            first_phoneme  = statement[3]
            second_phoneme = statement[4]
            third_phoneme  = statement[4]
            fourth_phoneme = statement[5]
            fifth_phoneme  = statement[6]
            sixth_phoneme  = statement[7].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts third_phoneme
              f.puts fourth_phoneme
              f.puts fifth_phoneme
              f.puts sixth_phoneme
              f.puts "mpx"
            } 
          elsif exact_bytes == 7
            file_name      = statement[2]

            first_phoneme   = statement[3]
            second_phoneme  = statement[4]
            third_phoneme   = statement[4]
            fourth_phoneme  = statement[5]
            fifth_phoneme   = statement[6]
            sixth_phoneme   = statement[7]
            seventh_phoneme = statement[8].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts third_phoneme
              f.puts fourth_phoneme
              f.puts fifth_phoneme
              f.puts sixth_phoneme
              f.puts seventh_phoneme
              f.puts "mpx"
            } 
          elsif exact_bytes == 8
            file_name      = statement[2]

            first_phoneme   = statement[3]
            second_phoneme  = statement[4]
            third_phoneme   = statement[4]
            fourth_phoneme  = statement[5]
            fifth_phoneme   = statement[6]
            sixth_phoneme   = statement[7]
            seventh_phoneme = statement[8]
            eighth_phoneme  = statement[9].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts third_phoneme
              f.puts fourth_phoneme
              f.puts fifth_phoneme
              f.puts sixth_phoneme
              f.puts seventh_phoneme
              f.puts eighth_phoneme
              f.puts "mpx"
            }
          elsif exact_bytes == 9
            file_name      = statement[2]

            first_phoneme   = statement[3]
            second_phoneme  = statement[4]
            third_phoneme   = statement[4]
            fourth_phoneme  = statement[5]
            fifth_phoneme   = statement[6]
            sixth_phoneme   = statement[7]
            seventh_phoneme = statement[8]
            eighth_phoneme  = statement[9]
            nineth_phoneme  = statement[10].tr ")", ""

            File.open("scripts/#{file_name}.niba", "a") { |f|
              f.puts "sccran"
              f.puts first_phoneme
              f.puts second_phoneme
              f.puts third_phoneme
              f.puts fourth_phoneme
              f.puts fifth_phoneme
              f.puts sixth_phoneme
              f.puts seventh_phoneme
              f.puts eighth_phoneme
              f.puts nineth_phoneme
              f.puts "mpx"
            } 
          else
            puts "Erreur: Byte count is to small or large."
          end

        ## Second Generation Predictioneering
        elsif statement[0] == "(gfloat"
          current_bytesize = statement[1].to_i

          if    current_bytesize == 1
            file_name = statement[2]

            first_integer = statement[2].tr ")", ""
            first_integer = first_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 2
            file_name     = statement[2]
            first_integer = statement[3].to_i

            second_integer = statement[4].tr ")", ""
            second_integer = second_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 3
            file_name      = statement[2]
            first_integer  = statement[3].to_i
            second_integer = statement[4].to_i

            third_integer = statement[5].tr ")", ""
            third_integer = third_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts third_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 4
            file_name      = statement[2]
            first_integer  = statement[3].to_i
            second_integer = statement[4].to_i
            third_integer  = statement[5].to_i

            fourth_integer = statement[6].tr ")", ""
            fourth_integer = fourth_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts third_integer
              f.puts fourth_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 5
            file_name      = statement[2]
            first_integer  = statement[3].to_i
            second_integer = statement[4].to_i
            third_integer  = statement[5].to_i
            fourth_integer = statement[6].to_i

            fifth_integer = statement[7].tr ")", ""
            fifth_integer = fifth_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts third_integer
              f.puts fourth_integer
              f.puts fifth_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 6
            file_name      = statement[2]
            first_integer  = statement[3].to_i
            second_integer = statement[4].to_i
            third_integer  = statement[5].to_i
            fourth_integer = statement[6].to_i
            fifth_integer  = statement[7].to_i

            sixth_integer = statement[8].tr ")", ""
            sixth_integer = sixth_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts third_integer
              f.puts fourth_integer
              f.puts fifth_integer
              f.puts sixth_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 7
            file_name      = statement[2]
            first_integer  = statement[3].to_i
            second_integer = statement[4].to_i
            third_integer  = statement[5].to_i
            fourth_integer = statement[6].to_i
            fifth_integer  = statement[7].to_i
            sixth_integer  = statement[8].to_i

            seventh_integer = statement[9].tr ")", ""
            seventh_integer = seventh_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts third_integer
              f.puts fourth_integer
              f.puts fifth_integer
              f.puts sixth_integer
              f.puts seventh_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 8
            file_name       = statement[2]
            first_integer   = statement[3].to_i
            second_integer  = statement[4].to_i
            third_integer   = statement[5].to_i
            fourth_integer  = statement[6].to_i
            fifth_integer   = statement[7].to_i
            sixth_integer   = statement[8].to_i
            seventh_integer = statement[9].to_i

            eighth_integer = statement[10].tr ")", ""
            eighth_integer = eighth_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts third_integer
              f.puts fourth_integer
              f.puts fifth_integer
              f.puts sixth_integer
              f.puts seventh_integer
              f.puts eighth_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          elsif current_bytesize == 9
            file_name       = statement[2]
            first_integer   = statement[3].to_i
            second_integer  = statement[4].to_i
            third_integer   = statement[5].to_i
            fourth_integer  = statement[6].to_i
            fifth_integer   = statement[7].to_i
            sixth_integer   = statement[8].to_i
            seventh_integer = statement[9].to_i
            eighth_integer  = statement[10].to_i

            nineth_integer = statement[11].tr ")", ""
            nineth_integer = nineth_integer.to_i

            File.open(file_name, "w") { |f|
              f.puts "fccran"
              f.puts first_integer
              f.puts second_integer
              f.puts third_integer
              f.puts fourth_integer
              f.puts fifth_integer
              f.puts sixth_integer
              f.puts seventh_integer
              f.puts eighth_integer
              f.puts nineth_integer
              f.puts "fenclg"
              f.puts "fccran"
            }
          else
            LegacyDSL.enclg("Erreur: Byte size is to large or small.")
          end

        ## Ahuzacos Logic
        elsif statement[0] == "(nema"
          first_noun  = statement[1]
          second_noun = statement[2]
          third_noun  = statement[3].tr ")", ""

          # Negates two nouns
          LegacyDSL.ne(first_noun, second_noun)

          # Confirms one noun
          LegacyDSL.mais(third_noun)
        elsif statement[0] == "(cemase"
          first_noun      = statement[1]
          first_adjective = statement[2]

          second_noun      = statement[3]
          second_adjective = statement[4]

          third_noun = statement[5]
          third_adj1 = statement[6]
          third_adj2 = statement[7]
          third_adj3 = statement[8].tr ")", ""

          # Specifies that and but_that
          LegacyDSL.cette(first_noun, first_adjective)
          LegacyDSL.maisette(second_noun, second_adjective)

          # Specifies the otherwise condition
          LegacyDSL.sinon(third_noun, third_adj1, third_adj2, third_adj3)
        elsif statement[0] == "(osv"
          object  = statement[1]
          subject = statement[2]
          verb    = statement[3].tr ")", ""

          LegacyDSL.enclg(LegacyDSL.sov(object, subject, verb))
        elsif statement[0] == "(sov"
          subject = statement[1]
          object  = statement[2]
          verb    = statement[3].tr ")", ""

          LegacyDSL.enclg(LegacyDSL.sov(subject, object, verb))
        elsif statement[0] == "(vos"
          verb    = statement[1]
          object  = statement[2]
          subject = statement[3].tr ")", ""

          LegacyDSL.enclg(LegacyDSL.vos(verb, object, verb))

        ## Specialized Lists
        elsif statement[0] == "(pgramo"
          o = statement[1]
          s = statement[2]
          v = statement[3].tr ")", ""

          LegacyDSL.pgramo(o, s, v)
        elsif statement[0] == "(pgrams"
          s = statement[1]
          o = statement[2]
          v = statement[3].tr ")", ""

          LegacyDSL.pgrams(s, o, v)
        elsif statement[0] == "(pgramv"
          v = statement[1]
          o = statement[2]
          s = statement[3].tr ")", ""

          LegacyDSL.pgramv(v, o, s)

        elsif statement[0] == "(ntupeo"
          o = statement[1]
          s = statement[2]
          v = statement[3].tr ")", ""

          LegacyDSL.ntupeo(o, s, v)
        elsif statement[0] == "(ntupes"
          s = statement[1]
          o = statement[2]
          v = statement[3].tr ")", ""

          LegacyDSL.ntupes(s, o, v)
        elsif statement[0] == "(ntupev"
          v = statement[1]
          o = statement[2]
          s = statement[3].tr ")", ""

          LegacyDSL.ntupev(v, o, s)

        ##########################################################################################
        #                                     Current ML Systems                                 #
        ##########################################################################################
        # These are the most current models are more designed to work as native primitive        #
        # structures for the programming / scripting language. One of the reasons this is, is    #
        # that one of the tasks the more complex models will be is to manage and control these   #
        # simpler machine learning models.                                                       #
        ##########################################################################################
        # Machine Learning Mechanics
        elsif statement[0] == "(bpr"
          first_symbol      = statement[1]
          first_description = statement[2]

          second_symbol      = statement[3]
          second_description = statement[4]

          third_symbol       = statement[5]
          third_description  = statement[6]

          bytepre(first_symbol, first_description,
                  second_symbol, second_description,
                  third_symbol, third_description)
        elsif statement[0] == "(dms"
          search_limit = statement[1].tr ")", ""
          search_limit = search_limit.to_i

          search_limit.times do
            ReinforcementStructures.dynamic_mode_switcher
          end

          current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
          current_information = File.read("data/statistics/label/current_information.txt")

          first_odds = 1 / current_probability
          second_odds = 1 / (1 - current_probability)

          puts "#{current_information} is #{first_odds} in favor and #{second_odds} against."
        elsif statement[0] == "(cath"
          symbol      = statement[1]
          description = statement[2]

          offset = statement[3].tr ")", ""
          offset = offset.to_f

          if symbol.nil?
            puts "Error: No Symbol"

            abort
          end

          if description.nil?
            puts "Error: No Description"

            abort
          end

          if offset.nil?
            puts "Error: No Offset"

            abort
          end

          LegacyDSL.cath(symbol, description, offset)

        ##########################################################################################
        #                             Legacy Machine Learning Features                           #
        ##########################################################################################
        # These are the legacy machine learning features while I work on optimizing the way that #
        # they work under the hood.                                                              #
        ##########################################################################################
        elsif statement[0] == "(hlim"
          search_space = statement[1].to_i

          search_space.times do
            LegacyML.hyper_statistics(statement[2], statement[3],
                                      statement[4], statement[5],
                                      statement[6], statement[7])

            ReinforcementStructures.dynamic_mode_switcher
          end
        elsif statement[0] == "(suivi"
          p = File.read("data/statistics/probability/current_probability.txt").to_f

          question1 = statement[1]
          question2 = statement[2]
          question3 = statement[3]
          question4 = statement[4]
          question5 = statement[5].tr ")", ""

          TreeStructure.inference(p, question1,
                                     question2,
                                     question3,
                                     question4,
                                     question4)
        else
          puts "Erreur: Non fonction"
        end
      end
    end
  end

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

    def self.scatter_script_nuebyte(file_limit)
      old_graveyard = File.read_lines("mce/aurn.txt").uniq.sort
      total_lines = old_graveyard.size.to_i
      index = 0

      total_lines.times do
        if index > file_limit
          abort
        else
          current_line = old_graveyard[index].chomp

          Obelisk::ObeliskNibaito.nuebyte_script(current_line)

          index = index + 1
        end
      end
    end

    def self.scatter_script_nibaito(file_limit)
      old_graveyard = File.read_lines("mce/aurn.txt").uniq.sort
      total_lines = old_graveyard.size.to_i
      index = 0

      total_lines.times do
        if index > file_limit
          abort
        else
          current_line = old_graveyard[index].chomp

          Obelisk::ObeliskNibaito.nibaito_script(current_line)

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

      "Vous est dormie, oyasumi #{deceased_process} de indice #{sampled_index}."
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

  class Archeology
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
end

module AwasunuDSL
  class LegacyDSL
    macro define_method(name, content)
      def {{name}}
        {{content}}
      end
    end

    define_method self.enc(input), print input
    define_method self.enclg(input), puts input

    ## Negation Logic
    define_method self.ne(first_noun, second_noun), LegacyDSL.enc("Ne #{first_noun} ou #{second_noun}, ")
    define_method self.mais(third_noun), LegacyDSL.enclg("mais c'est #{third_noun}.")

    ## Contrastif
    define_method      self.cette(noun, color), LegacyDSL.enc("Cette #{noun} est #{color}. ")
    define_method   self.maisette(noun, color), LegacyDSL.enc("Maisette #{noun} est #{color}. ")
    define_method self.sinon(noun, c1, c2, c3), LegacyDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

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
    define_method self.add(fn, sn), LegacyDSL.enclg(fn + sn)
    define_method self.sub(fn, sn), LegacyDSL.enclg(fn - sn)
    define_method self.div(fn, sn), LegacyDSL.enclg(fn / sn)
    define_method self.mul(fn, sn), LegacyDSL.enclg(fn * sn)
    define_method self.mod(fn, sn), LegacyDSL.enclg(fn % sn)

    ## Complex Math
    define_method self.expo(fn, sn), LegacyDSL.enclg(fn ** sn)
    define_method self.gcb(bit_size), LegacyDSL.enclg(bit_size)
    define_method self.gcc(bit_size, channel_count), LegacyDSL.enclg((bit_size ** 2) * channel_count)

    ### Convert probability to odds
    define_method self.cvo(probability, from_one), LegacyDSL.enclg(LegacyDSL.div(from_one, probability))

    ## Player Mechanics
    define_method self.plure(player, enemy_name), LegacyDSL.enclg("#{player} has lured #{enemy_name} in their direction.")
    define_method self.pstun(player, enemy_name), LegacyDSL.enclg("#{player} has stunned #{enemy_name} temporarily.")
    define_method self.ptrap(player, enemy_name, location), LegacyDSL.enclg("#{player} has trapped #{enemy_name} in #{location}.")

    ## Gribatomaton Mechanics
    define_method self.plure(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has lured #{enemy_name} in their direction.")
    define_method self.pstun(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has stunned #{enemy_name} temporarily.")
    define_method self.ptrap(gribatoma, enemy_name, location), LegacyDSL.enclg("#{gribatoma} has trapped #{enemy_name} in #{location}.")

    ## Enemy Mechanics
    define_method self.plure(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has lured #{player} in their direction.")
    define_method self.pstun(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has stunned #{player} temporarily.")
    define_method self.ptrap(enemy_name, player, location), LegacyDSL.enclg("#{enemy_name} has trapped #{player} in #{location}.")
  end

  class LegacyGameMechanics
    ######################################################################################
    #                                    Legacy AI                                       #
    ######################################################################################
    def self.find_candidate
      ## Determining user data and user choice.
      value = File.read("_input/user/user_choice.txt").to_s.to_i

      user_data   = File.readlines("_data/user/candidates.txt")
      user_choice = user_data[value]

      ## Processing AI focused data
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_initial_candidate = user_data[ai_choice]
      ai_search_limit      = user_data.size.to_i

      ## Create AI data from user data.
      ai_search_limit.times do
        if ai_choice == user_choice
          puts "The specific candidate was found. Terminating selection..."

          ai_data      = user_data.slice!(ai_choice)

          open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        else
          puts "The specific candidate is not found..."
        end
      end

      ## AI processing data.
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_data              = File.readlines("_data/ai/candidates.txt")
      ai_search_limit      = ai_data.size.to_i
      ai_next_candidate    = ai_data[ai_choice]

      ai_search_limit.times do
        if ai_next_candidate == user_choice
          ai_final_candidate = ai_next_candidate
    
          puts "Candidate found, processing input..."; sleep(1)

          open("_posts/input.md", "w") { |f|
            f.puts "## #{date_title}"
            f.puts "By process of elimination, the bot chose: #{ai_final_candidate}"
          }
        else
          puts "Candidate is not yet found..."

          ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
          ai_data              = File.readlines("_data/ai/candidates.txt")
          ai_search_limit      = ai_data.size.to_i
          ai_next_candidate    = ai_data[ai_choice]

          ai_data      = user_data.slice!(ai_choice)

          open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        end
      end
    end

    def self.determine_damage(player_level, player_hp, base_gravity)
      # player_level = player_level.to_i
      # player_hp    = player_hp * player_level
      # base_gravity = base_gravity.to_f

      current_probability1 = 0.015
      current_probability2 = 0.015
      current_probability3 = 0.015

      gravitic1 = base_gravity * current_probability1 # -0.0000015 # current_probability1
      gravitic2 = base_gravity * current_probability2 # -0.0000015 # current_probability2
      gravitic3 = base_gravity * current_probability3 # -0.0000015 # current_probability3

      scaled_damage1 = 1.0 - gravitic1
      scaled_damage2 = 1.0 - gravitic2
      scaled_damage3 = 1.0 - gravitic3

      sum_of_each = ( scaled_damage1 + scaled_damage2 + scaled_damage3 ) / 3

      damage_rate = 10 - ( player_hp * ( 1.0 - sum_of_each ) )

      print "The players damage rate is: [ "
      print player_hp - damage_rate
      puts " ]"
    end
  end

  class EnemyTracking
    def self.find_candidate
      ## Determining user data and user choice.
      value = File.read("_input/user/user_choice.txt").to_s.to_i

      user_data   = File.readlines("_data/user/candidates.txt")
      user_choice = user_data[value]

      ## Processing AI focused data
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_initial_candidate = user_data[ai_choice]
      ai_search_limit      = user_data.size.to_i

      ## Create AI data from user data.
      ai_search_limit.times do
        if ai_choice == user_choice
          puts "The specific candidate was found. Terminating selection..."

          ai_data      = user_data.slice!(ai_choice)

          open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        else
          puts "The specific candidate is not found..."
        end
      end

      ## AI processing data.
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_data              = File.readlines("_data/ai/candidates.txt")
      ai_search_limit      = ai_data.size.to_i
      ai_next_candidate    = ai_data[ai_choice]

      ai_search_limit.times do
        if ai_next_candidate == user_choice
          ai_final_candidate = ai_next_candidate
    
          puts "Candidate found, processing input..."; sleep(1)

          File.open("_posts/input.md", "w") { |f|
            f.puts "## #{date_title}"
            f.puts "By process of elimination, the bot chose: #{ai_final_candidate}"
          }
        else
          puts "Candidate is not yet found..."

          ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
          ai_data              = File.readlines("_data/ai/candidates.txt")
          ai_search_limit      = ai_data.size.to_i
          ai_next_candidate    = ai_data[ai_choice]

          ai_data      = user_data.slice!(ai_choice)

          File.open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        end
      end
    end

    def self.determine_damage(player_level, player_hp, base_gravity)
      # player_level = player_level.to_i
      # player_hp    = player_hp * player_level
      # base_gravity = base_gravity.to_f

      current_probability1 = 0.015
      current_probability2 = 0.015
      current_probability3 = 0.015

      gravitic1 = base_gravity * current_probability1 # -0.0000015 # current_probability1
      gravitic2 = base_gravity * current_probability2 # -0.0000015 # current_probability2
      gravitic3 = base_gravity * current_probability3 # -0.0000015 # current_probability3

      scaled_damage1 = 1.0 - gravitic1
      scaled_damage2 = 1.0 - gravitic2
      scaled_damage3 = 1.0 - gravitic3

      sum_of_each = ( scaled_damage1 + scaled_damage2 + scaled_damage3 ) / 3

      damage_rate = 10 - ( player_hp * ( 1.0 - sum_of_each ) )

      print "The players damage rate is: [ "
      print player_hp - damage_rate
      puts " ]"
    end
  end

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

  class LegacyML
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

    def self.hyper_statistics(a1, a2, b1, b2, c1, c2)
      a = [ a1, a2 ]
      b = [ b1, b2 ]
      c = [ c1, c2 ]
  
      d = convert_to_piano_to_percent(generate_bounded_probability)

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
      current_information = "'#{current_label}', '#{current_description}'"
  
      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",            current_information)
      File.write("data/statistics/description/current_description.txt",      current_description)
      File.write("data/statistics/symbol/current_label.txt",                 current_label)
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

    dmatrice self.nuitmarcheuse(n, i, g, h, t, w, a, l, k, e, r, b, c, d, f, j, m, o, p, q, s, u, v), [[[ n, i, g ], [ e, r, a ], [ j, k, m ], [ h, t, w ], [ b, c, d ], [ o, p, q ], [ a, l, k ], [ e, f, g ], [ s, u, v ]], [[ j, k, m ], [ n, i, g ], [ e, r, a ], [ o, p, q ], [ h, t, w ], [ b, c, d ], [ s, u, v ], [ a, l, k ], [ e, f, g ]], [[ e, r, a ], [ j, k, m ], [ n, i, g ], [ b, c, d ], [ o, p, q ], [ h, t, w ], [ e, f, g ], [ s, u, v ], [ a, l, k ]]]

    dmatrice self.marcheuse_de_jour(d, a, y, w, l, k, e, r, b, c, f, g, h, i, j, m, n, o, p, q, s, t, u, v, x), [[[d, a, y], [c, f, g], [p, q, s], [w, l, k], [h, i, j], [t, u, v], [e, r, b], [m, n, o], [w, x, y]], [[p, q, s], [d, a, y], [c, f, g], [t, u, v], [w, l, k], [h, i, j], [w, x, y], [e, r, b], [m, n, o]], [[c, f, g], [p, q, s], [d, a, y], [h, i, j], [t, u, v], [w, l, k], [m, n, o], [w, x, y], [e, r, b]]]

    dmatrice self.devesfukyana(d, e, v, s, f, u, k, y, a, n, b, c, g, h, i, j, m, o, p, q, t, w, x, z), [[[ d, e, v ], [ n, b, c ], [ o, pu, q ], [ s, f, u ], [ g, h, i ], [ t,  w, x ], [ k, y, a ], [ j, l, m ], [ z,  d, e ]], [[ o, pu, q ], [ d, e, v ], [ n, b, c ], [ t,  w, x ], [ s, f, u ], [ g, h, i ], [ z,  d, e ], [ k, y, a ], [ j, l, m ]], [ [ n, b, c ], [ o, pu, q ], [ d, e, v ], [ g, h, i ], [ t,  w, x ], [ s, f, u ], [ j, l, m ], [ z,  d, e ], [ k, y, a ]]]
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
    selector_set self.lim1(a, b),       [a, b].sample

    # Basic Two
    selector_set self.row2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
    selector_set self.col2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
    selector_set self.arr2(a, b, c, d, e, f), [a, b, c, d, e, f].sample

    # Edge Cases
    selector_set self.row3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
    selector_set self.col3(a, b, c, d, e, f), [a, b, c, d, e, f].sample

    # Complex Algorithm
    selector_set trifid_row(a, b, c), [a, b, c].sample

    ## Primary Complexity
    selector_set trifid_col(a1, a2, a3, a4, a5, a6, a7, a8, a9), [a1, a2, a3, a4, a5, a6, a7, a8, a9].sample

    selector_set trifid_arr(a, b, c), [a, b, c].sample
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

  ## Inferences are based on five followup questions.
  class TreeStructure
    def self.inference(p, *args)
      q1, q2, q3, q4, q5 = args

      case p
      when -0.0003..0.1250; puts q1
      when  0.1260..0.3330; puts q2
      when  0.3331..0.5659; puts q3
      when  0.5660..0.7500; puts q4
      when  0.7501..0.9999; puts q5
      else
        " [ I'm not sure the right question to ask. ]"
      end
    end
  end

  class SecondGenerationML
    ###################################################################################################
    #                                         Byte Predictor                                          #
    ###################################################################################################
    # This drastically alters the machine learning implementation so that it can be used in the       #
    # bytecode interpreter.                                                                           #
    ###################################################################################################
    def self.bytepre(a1, a2, b1, b2, c1, c2)
      ## Labels
      labels = MatrixTypes.level_three_negative(a1, b1, c1)

      ## Descriptions
      descriptions = MatrixTypes.level_three_negative(a2, b2, c2)

      ## Probabilities
      probabilities = MatrixTypes.level_three_negative(0.125, 0.3625, 0.60)

      nrow = SelectorTypes.row1(-1, -2, -3)
      ncol = SelectorTypes.col1(-1, -2, -3)
      narr = SelectorTypes.arr1(-1, -2, -3)

      nlim = SelectorTypes.lim1(-1, -2)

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
      current_probability  = probabilities[active_row][active_col][active_arr][active_lim]

      converted_chances    = 1 / current_probability

      current_information  = "[#{current_label}, #{current_descriptions}]"

      print "#{current_information} #{current_probability}\n"

      converted_chances    = 1 / current_probability

      File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
      File.write("data/statistics/label/current_information.txt",       current_information)

      current_information = [current_label, current_descriptions, current_probability]

      if current_probability > 0.9
        current_probability = 1 - current_probability

        current_probability
      else
        current_probability
      end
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

  class ComplexSimulations
    def self.night_walker(*args)
      n1, n2, i1, i2, g1, g2,
      h1, h2, t1, t2, w1, w2,
      a1, a2, l1, l2, k1, k2,
      e1, e2, r1, r2, b1, b2,
      c1, c2, d1, d2, f1, f2,
      j1, j2, m1, m2, o1, o2,
      p1, p2, q1, q2, s1, s2,
      u1, u2,         v1, v2 = args

      ## Mapping To Arrays
      n = [n1, n2, 0.00008218955290540]; i = [t1, t2, 0.00008218955290540];
      g = [g1, g2, 0.00008218955290540]; h = [h1, h2, 0.00008218955290540];
      t = [t1, t2, 0.00008218955290540]; w = [w1, w2, 0.00008218955290540];
      a = [a1, a2, 0.00008218955290540]; l = [l1, l2, 0.00008218955290540];
      k = [k1, k2, 0.00008218955290540]; e = [e1, e2, 0.00008218955290540];
      r = [r1, r2, 0.00008218955290540]; b = [b1, b2, 0.00008218955290540];
      c = [c1, c2, 0.00008218955290540]; d = [d1, d2, 0.00008218955290540];
      f = [f1, f2, 0.00008218955290540]; j = [j1, j2, 0.00008218955290540];
      m = [m1, m2, 0.00008218955290540]; o = [o1, o2, 0.00008218955290540];
      p = [p1, p2, 0.00008218955290540]; q = [q1, q2, 0.00008218955290540];
      s = [s1, s2, 0.00008218955290540]; u = [u1, u2, 0.00008218955290540];
      v = [v1, v2, 0.00008218955290540];

      symbols     = MatrixTypes.nuitmarcheuse(n[0], i[0], g[0], h[0], t[0],
                                              w[0], a[0], l[0], k[0], e[0],
                                              r[0], b[0], c[0], d[0], f[0],
                                              j[0], m[0], o[0], p[0], q[0],
                                              s[0],       u[0],       v[0])

      description = MatrixTypes.nuitmarcheuse(n[1], i[1], g[1], h[1], t[1],
                                              w[1], a[1], l[1], k[1], e[1],
                                              r[1], b[1], c[1], d[1], f[1],
                                              j[1], m[1], o[1], p[1], q[1],
                                              s[1],       u[1],       v[1])

      confidence_scores = MatrixTypes.nuitmarcheuse(n[2], i[2], g[2], h[2], t[2],
                                                    w[2], a[2], l[2], k[2], e[2],
                                                    r[2], b[2], c[2], d[2], f[2],
                                                    j[2], m[2], o[2], p[2], q[2],
                                                    s[2],       u[2],       v[2])

      balancer     = [-0.999, -0.874, -0.449, -0.2245, -0.125, 0.125, 0.2245, 0.449, 0.874, 0.999].sample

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

      current_symbol      = symbols[active_row][active_col][active_lim]
      current_description = description[active_row][active_col][active_lim]
      current_probability = confidence_scores[active_row][active_col][active_lim] * balancer
    end
  end
end

module LegacyGameMechanics
  class LinguaFranca
    ################################################################################################
    #                                     Standard Functions                                       #
    ################################################################################################
    def self.parle(phrase)
      sleep 2.seconds
  
      puts phrase
    end

    def self.bokette(phrase)
      sleep 2.seconds
  
      puts phrase
    end

    def self.cette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."

        abort
      end

      print "Cette #{x} es #{y}. "
    end

    def self.bokecette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      sleep 2.seconds

      print "Cette #{x} es #{y}. "
    end

    def self.maisette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."

        abort
      end

      puts "Mais cette #{x} es ne #{y}."
    end

    def self.bokemaisette(x, y)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      sleep 2.seconds

      puts "Mais cette #{x} es ne #{y}."
    end

    def self.sinon(x, y, z)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      if z == ""
        puts "X is not provided."
    
        abort
      end

      puts "Sinon #{x} es ne #{y} ou #{z}."
    end

    def self.bokesinon(x, y, z)
      if x == ""
        puts "X is not provided."
    
        abort
      end
  
      if y == ""
        puts "X is not provided."
    
        abort
      end

      if z == ""
        puts "X is not provided."
    
        abort
      end

      sleep 2.seconds

      puts "Sinon #{x} es ne #{y} ou #{z}."
    end

    ################################################################################################
    #                                        File In / Out                                         #
    ################################################################################################
    def self.ouvert(a, b, c, d, e, g)
      File.open(a, "a") { |f|
        f.puts b
      }

      File.open(c, "a") { |f|
        f.puts d
      }

      File.open(e, "a") { |f|
        f.puts g
      }
    end
    
    # Moves the old file to an isolated directory. A is the old file name, B is the new directory.
    # C is equal to the old file name, D is the placehodler txt.
    def self.wabisab(a, b, c)
      wabisab("hello.txt", "hello", "hello.txt", "placeholder text")

      old_file = File.read(a)
      
      new_file = "#{old_file}"
      
      system("rm #{a}; mkdir #{b}")
      
      File.open("#{b}/#{a}", "w") { |f|
        f.puts new_file
      }
      
      File.open("#{c}", "w") { |f|
        f.puts d
      }
    end

    # The most extreme for of file destruction distinction from Wabisabi. Only use when files are actively dangerous.
    def self.yokai(a)
      system("shred #{a}; bzip2 #{a}; shred --force #{a}.bz2; trash #{a}.bz2")
    end
  end

  class AnalytiqueDSL
    def self.evaluate_malicious_users(e, f, g, h)
      user_percents = [[ e, f, g ], [ :version0p1p0, :version0p1p1, :version_all ]]

      github_clones = h

      human_users = [user_percents[0][0], user_percents[1][1]]
      bot_users   = [user_percents[0][1], user_percents[1][0]]
      malicious   = [user_percents[0][2], user_percents[1][2]]

      a = human_users
      b = bot_users
      c = malicious

      malicious_humans = [human_users[0] * malicious[0], human_users[1]]
      malicious_bots   = [bot_users[0]   * malicious[0], bot_users[1]]
  
      d = malicious_humans
      e = malicious_bots

      puts "[ #{malicious_humans[0]}, #{malicious_humans[1]} ] About #{malicious_humans[0] * 10} of malicious users are humans."
      puts "[ #{malicious_bots[0]}, #{malicious_bots[1]} ] About #{malicious_bots[0] * 10} of malicious users are bots."

      # [ 0.09889181074248685, version0p1p1 ] Nine percent of malicious users are humans
      # [ 0.06846356125751316, version0p1p0 ] Seven percent of malicious users are bots.

      # Result: 0.777777778 of users are malicious bots.

      user_types = [[
        [[a[0], a[0]], [a[0], b[0]], [a[0], c[0]], [a[0], d[0]], [a[0], e[0]]],
        [[b[0], a[0]], [b[0], b[0]], [b[0], c[0]], [b[0], d[0]], [b[0], e[0]]],
        [[c[0], a[0]], [c[0], b[0]], [c[0], c[0]], [c[0], d[0]], [c[0], e[0]]],
        [[d[0], a[0]], [d[0], b[0]], [d[0], c[0]], [d[0], d[0]], [d[0], e[0]]],
        [[e[0], a[0]], [e[0], b[0]], [e[0], c[0]], [e[0], d[0]], [e[0], e[0]]],
      ], [
        [[a[1], a[1]], [a[1], b[1]], [a[1], c[1]], [a[1], d[1]], [a[1], e[1]]],
        [[b[1], a[1]], [b[1], b[1]], [b[1], c[1]], [b[1], d[1]], [b[1], e[1]]],
        [[c[1], a[1]], [c[1], b[1]], [c[1], c[1]], [c[1], d[1]], [c[1], e[1]]],
        [[d[1], a[1]], [d[1], b[1]], [d[1], c[1]], [d[1], d[1]], [d[1], e[1]]],
        [[e[1], a[1]], [e[1], b[1]], [e[1], c[1]], [e[1], d[1]], [e[1], e[1]]],
      ]]

      ## Snatch the a random current version and probability
      #versions = user_types[1]
      #probabilities = user_types

      row_options = [0, 1, 2, 3, 4]
      col_options = [0, 1, 2, 3, 4]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_version     = user_types[1][cur_row][cur_col][cur_arr]
      current_probability = user_types[0][cur_row][cur_col][cur_arr]

      puts "[ #{current_version}, #{current_probability} ]"

      malicious_github_humans = [malicious_humans[0] / github_clones, user_percents[1][1]]
      malicious_github_bots   = [malicious_bots[0] / github_clones,   user_percents[1][0]]

      print "[ #{malicious_github_humans[0]}, #{malicious_github_humans[1]} ] About #{malicious_github_humans[0]} malicious github users are humans."; puts " "
      print "[ #{malicious_github_bots[0]}, #{malicious_github_bots[1]} ] About #{malicious_github_bots[0]} malicious github users are bots."; puts " "
    end

    def self.evaluate_github_visitors(a, b, c)
      get_revealed_traffic    = a / b.to_f
      get_cloaked_traffic     = 1 - get_revealed_traffic.to_f
  
      get_revealed_percentage = c

      get_revealed_malicious_ratio = get_revealed_traffic * get_revealed_percentage
      get_cloaked_malicious_ratio  = get_cloaked_traffic * get_revealed_percentage
    
      visitor_traffic = [[:cloaked_traffic, :revealed_traffic, :percentrage_revealed_malicious], [get_revealed_traffic, get_cloaked_traffic, get_revealed_percentage]]
  
      cloaked_probability  = [ visitor_traffic[0][0], visitor_traffic[1][0] ]
      revealed_probability = [ visitor_traffic[0][0], visitor_traffic[1][0] ]
  
      cloaked_malicious_users  = "The amount of cloaked malicious users are #{get_cloaked_malicious_ratio}."
      revealed_malicious_users = "The amount of revealed malicious users are #{get_revealed_malicious_ratio}."
  
      puts cloaked_malicious_users
      puts revealed_malicious_users
    end

    def self.evaluate_yt_stats(a, b, c, d, e, f, specified_percent)
      user_channels = [[:main_channel, :secondary_channel, :tertiary_channel], [a, c, e]]
  
      subscriber_count = [b, d, f]
  
      mc_human_users     = [user_channels[0][0], subscriber_count[0]]
      sc_human_users     = [user_channels[0][1], subscriber_count[1]]
      tc_human_users     = [user_channels[0][2], subscriber_count[2]]
 
      husers_mc = 1 - ( 1 / ( 166 * 0.55 ) )
      husers_sc = 1 - ( 1 / ( 87 * 0.55 ) )
      husers_tc = 1 - ( 1 / ( 17 * 0.55 ) )
  
      hbot_mc = 1 - husers_mc
      hbot_sc = 1 - husers_sc
      hbot_tc = 1 - husers_tc
 
      hmal_mc = hbot_mc * hbot_mc
      hmal_sc = hbot_sc * hbot_sc
      hmal_tc = hbot_tc * hbot_tc
  
      malicious_users_mc = 0.9 * ( specified_percent*mc_human_users[1] )
      malicious_users_sc = 0.9 * ( specified_percent*sc_human_users[1] )
      malicious_users_tc = 0.9 * ( specified_percent*tc_human_users[1] )
  
      puts "[ #{mc_human_users[0]} #{husers_mc}, #{hbot_mc} #{hmal_mc} ] The amount of malicious users is #{malicious_users_mc}"
      puts "[ #{sc_human_users[0]} #{husers_sc}, #{hbot_sc} #{hmal_sc} ] The amount of malicious users is #{malicious_users_sc}"
      puts "[ #{tc_human_users[0]} #{husers_tc}, #{hbot_tc} #{hmal_tc} ] The amount of malicious users is #{malicious_users_tc}"
    end

    def self.difference_in_traffic(a, b)
      differential_percent = a.to_f / b.to_f
  
      puts "The difference between Rubygems #{a} and Youtube #{b} is #{differential_percent} percent."
    end
  end
end

class NuebyteInterpreters
  def self.nuebyte_script
    file_name = ARGV[0].to_s

    script      = File.read_lines("#{file_name}")
    total_lines = script.size.to_i
    index = 0

    total_lines.times do
      current_line = script[index].chomp

      Parsers.nuebyte(current_line)

      index = index + 1
    end
  end

  def self.nuebyte_repl
    system("clear")

    puts "Welcome to Nibaito, compiled on Linux."

    loop do
      print " >>> "; line = gets.not_nil!.chomp

      Parsers.nuebyte(line)
    end
  end
end

class NibaitoInterpreters
  def self.nibaito_script
    file_name = ARGV[0].to_s

    script      = File.read_lines("#{file_name}")
    total_lines = script.size.to_i
    index = 0

    total_lines.times do
      current_line = script[index].chomp

      Parsers.nibaito(current_line)

      index = index + 1
    end
  end

  def self.nibaito_repl
    system("clear")

    puts "Welcome to Nibaito, compiled on Linux."

    loop do
      print " >>> "; line = gets.not_nil!.chomp

      Parsers.nibaito(line)
    end
  end
end

class Parsers
  def self.nuebyte(line)
    istack = File.read_lines("data/istack/istack.txt")
    sstack = File.read_lines("data/sstack/sstack.txt")

    statement = line

    # Checks for function names && does further processing.
    if statement == "cls"; system("clear")

    # Checks for numbers
    elsif statement ==  "0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

    # Checks for letters.
    elsif statement == "A"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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
    elsif statement == "_"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Search Space
    elsif statement == "two"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "2" }
    elsif statement == "fro"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "4" }
    elsif statement == "six"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "6" }
    elsif statement == "eit"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "8" }

    ## Prime Numbers
    elsif statement == "tre"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "3" }
    elsif statement == "fiv"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "5" }
    elsif statement == "sev"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "7" }
    elsif statement == "nin"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "9" }

    ## symbols
    elsif statement == "("; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ")"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ":"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "\n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "
" }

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

    ## Stack Mananagement
    elsif statement ==     "pstack";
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
    elsif statement == "cstack"
      File.open("data/sstack/sstack.txt", "w") { |f| f.puts "" }
    elsif statement == "istack";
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
    elsif statement == "zstack"
      File.open("data/istack/istack.txt", "w") { |f| }
    elsif statement == "ext"
      abort
    else
    end
  end

  def self.nibaito(statement)
    ## Nibaito
    if    statement ==  "ba"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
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

      print LegacyDSL.div(1, total_values.sum)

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

      puts LegacyDSL.div(1, total_values.sum)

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
      statement = statement.tr ")", %Q()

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
      elsif statement[0] == "(shg" # sangehommage
        input = statement[1]

        File.open("data/player/player_input/input.txt", "w") { |f|
          f.puts
        }
      elsif statement[0] == "(add"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.add(num1, num2)
      elsif statement[0] == "(sub"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.sub(num1, num2)
      elsif statement[0] == "(mul"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.mul(num1, num2)
      elsif statement[0] == "(div"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.div(num1, num2)
      elsif statement[0] == "(mod"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.mod(num1, num2)
      elsif statement[0] == "(expo"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.expo(num1, num2)
      elsif statement[0] == "(gcb"
        num1 = statement[1].tr ")", ""
        num1 = num1.to_i

        LegacyDSL.gcb(num1)
      elsif statement[0] == "(gcc"
        num1 = statement[1].to_i

        num2 = statement[2].tr ")", ""
        num2 = num2.to_i

        LegacyDSL.gcc(num1, num2)
      elsif statement[0] == "(cvo"
        probability = statement[1].to_i

        from_one = statement[2].tr ")", ""
        from_one = from_one.to_i

        LegacyDSL.cvo(probability, from_one)
      elsif statement[0] == "(gnu1"
        file_name = statement[1]
        iv        = statement[2].tr ")", ""

        EmpilationCommandStructure.gnu1(file_name, iv)
      elsif statement[0] == "(gnu2"
        file_name = statement[1]
        iv        = statement[2].tr ")", ""

        EmpilationCommandStructure.gnu2(file_name, iv)
      elsif statement[0] == "(mpx"
        exact_bytes = statement[1].to_i

        if    exact_bytes == 1
          file_name     = statement[2]
          first_phoneme = statement[3].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts "mpx"
          }
        elsif exact_bytes == 2
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts "mpx"
          }
        elsif exact_bytes == 3
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[5].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 4
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[4]
          fourth_phoneme = statement[5].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts "mpx"
          }
        elsif exact_bytes == 5
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[4]
          fourth_phoneme = statement[5]
          fifth_phoneme  = statement[6].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts "mpx"
          }
        elsif exact_bytes == 6
          file_name      = statement[2]

          first_phoneme  = statement[3]
          second_phoneme = statement[4]
          third_phoneme  = statement[4]
          fourth_phoneme = statement[5]
          fifth_phoneme  = statement[6]
          sixth_phoneme  = statement[7].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 7
          file_name      = statement[2]

          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[4]
          fourth_phoneme  = statement[5]
          fifth_phoneme   = statement[6]
          sixth_phoneme   = statement[7]
          seventh_phoneme = statement[8].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts seventh_phoneme
            f.puts "mpx"
          } 
        elsif exact_bytes == 8
          file_name      = statement[2]

          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[4]
          fourth_phoneme  = statement[5]
          fifth_phoneme   = statement[6]
          sixth_phoneme   = statement[7]
          seventh_phoneme = statement[8]
          eighth_phoneme  = statement[9].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts seventh_phoneme
            f.puts eighth_phoneme
            f.puts "mpx"
          }
        elsif exact_bytes == 9
          file_name      = statement[2]

          first_phoneme   = statement[3]
          second_phoneme  = statement[4]
          third_phoneme   = statement[4]
          fourth_phoneme  = statement[5]
          fifth_phoneme   = statement[6]
          sixth_phoneme   = statement[7]
          seventh_phoneme = statement[8]
          eighth_phoneme  = statement[9]
          nineth_phoneme  = statement[10].tr ")", ""

          File.open("scripts/#{file_name}.niba", "a") { |f|
            f.puts "sccran"
            f.puts first_phoneme
            f.puts second_phoneme
            f.puts third_phoneme
            f.puts fourth_phoneme
            f.puts fifth_phoneme
            f.puts sixth_phoneme
            f.puts seventh_phoneme
            f.puts eighth_phoneme
            f.puts nineth_phoneme
            f.puts "mpx"
          } 
        else
          puts "Erreur: Byte count is to small or large."
        end

      ## Second Generation Predictioneering
      elsif statement[0] == "(gfloat"
        current_bytesize = statement[1].to_i

        if    current_bytesize == 1
          file_name = statement[2]

          first_integer = statement[2].tr ")", ""
          first_integer = first_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 2
          file_name     = statement[2]
          first_integer = statement[3].to_i

          second_integer = statement[4].tr ")", ""
          second_integer = second_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 3
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i

          third_integer = statement[5].tr ")", ""
          third_integer = third_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 4
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i

          fourth_integer = statement[6].tr ")", ""
          fourth_integer = fourth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 5
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i
          fourth_integer = statement[6].to_i

          fifth_integer = statement[7].tr ")", ""
          fifth_integer = fifth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 6
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i
          fourth_integer = statement[6].to_i
          fifth_integer  = statement[7].to_i

          sixth_integer = statement[8].tr ")", ""
          sixth_integer = sixth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 7
          file_name      = statement[2]
          first_integer  = statement[3].to_i
          second_integer = statement[4].to_i
          third_integer  = statement[5].to_i
          fourth_integer = statement[6].to_i
          fifth_integer  = statement[7].to_i
          sixth_integer  = statement[8].to_i

          seventh_integer = statement[9].tr ")", ""
          seventh_integer = seventh_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts seventh_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 8
          file_name       = statement[2]
          first_integer   = statement[3].to_i
          second_integer  = statement[4].to_i
          third_integer   = statement[5].to_i
          fourth_integer  = statement[6].to_i
          fifth_integer   = statement[7].to_i
          sixth_integer   = statement[8].to_i
          seventh_integer = statement[9].to_i

          eighth_integer = statement[10].tr ")", ""
          eighth_integer = eighth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts seventh_integer
            f.puts eighth_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        elsif current_bytesize == 9
          file_name       = statement[2]
          first_integer   = statement[3].to_i
          second_integer  = statement[4].to_i
          third_integer   = statement[5].to_i
          fourth_integer  = statement[6].to_i
          fifth_integer   = statement[7].to_i
          sixth_integer   = statement[8].to_i
          seventh_integer = statement[9].to_i
          eighth_integer  = statement[10].to_i

          nineth_integer = statement[11].tr ")", ""
          nineth_integer = nineth_integer.to_i

          File.open(file_name, "w") { |f|
            f.puts "fccran"
            f.puts first_integer
            f.puts second_integer
            f.puts third_integer
            f.puts fourth_integer
            f.puts fifth_integer
            f.puts sixth_integer
            f.puts seventh_integer
            f.puts eighth_integer
            f.puts nineth_integer
            f.puts "fenclg"
            f.puts "fccran"
          }
        else
          LegacyDSL.enclg("Erreur: Byte size is to large or small.")
        end

      ## Ahuzacos Logic
      elsif statement[0] == "(nema"
        first_noun  = statement[1]
        second_noun = statement[2]
        third_noun  = statement[3].tr ")", ""

        # Negates two nouns
        LegacyDSL.ne(first_noun, second_noun)

        # Confirms one noun
        LegacyDSL.mais(third_noun)
      elsif statement[0] == "(cemase"
        first_noun      = statement[1]
        first_adjective = statement[2]

        second_noun      = statement[3]
        second_adjective = statement[4]

        third_noun = statement[5]
        third_adj1 = statement[6]
        third_adj2 = statement[7]
        third_adj3 = statement[8].tr ")", ""

        # Specifies that and but_that
        LegacyDSL.cette(first_noun, first_adjective)
        LegacyDSL.maisette(second_noun, second_adjective)

        # Specifies the otherwise condition
        LegacyDSL.sinon(third_noun, third_adj1, third_adj2, third_adj3)
      elsif statement[0] == "(osv"
        object  = statement[1]
        subject = statement[2]
        verb    = statement[3].tr ")", ""

        LegacyDSL.enclg(LegacyDSL.sov(object, subject, verb))
      elsif statement[0] == "(sov"
        subject = statement[1]
        object  = statement[2]
        verb    = statement[3].tr ")", ""

        LegacyDSL.enclg(LegacyDSL.sov(subject, object, verb))
      elsif statement[0] == "(vos"
        verb    = statement[1]
        object  = statement[2]
        subject = statement[3].tr ")", ""

        LegacyDSL.enclg(LegacyDSL.vos(verb, object, verb))

      ## Specialized Lists
      elsif statement[0] == "(pgramo"
        o = statement[1]
        s = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.pgramo(o, s, v)
      elsif statement[0] == "(pgrams"
        s = statement[1]
        o = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.pgrams(s, o, v)
      elsif statement[0] == "(pgramv"
        v = statement[1]
        o = statement[2]
        s = statement[3].tr ")", ""

        LegacyDSL.pgramv(v, o, s)

      elsif statement[0] == "(ntupeo"
        o = statement[1]
        s = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.ntupeo(o, s, v)
      elsif statement[0] == "(ntupes"
        s = statement[1]
        o = statement[2]
        v = statement[3].tr ")", ""

        LegacyDSL.ntupes(s, o, v)
      elsif statement[0] == "(ntupev"
        v = statement[1]
        o = statement[2]
        s = statement[3].tr ")", ""

        LegacyDSL.ntupev(v, o, s)

      ##########################################################################################
      #                                     Current ML Systems                                 #
      ##########################################################################################
      # These are the most current models are more designed to work as native primitive        #
      # structures for the programming / scripting language. One of the reasons this is, is    #
      # that one of the tasks the more complex models will be is to manage and control these   #
      # simpler machine learning models.                                                       #
      ##########################################################################################
      # Machine Learning Mechanics
      elsif statement[0] == "(bpr"
        first_symbol      = statement[1]
        first_description = statement[2]

        second_symbol      = statement[3]
        second_description = statement[4]

        third_symbol       = statement[5]
        third_description  = statement[6]

        bytepre(first_symbol, first_description,
                second_symbol, second_description,
                third_symbol, third_description)
      elsif statement[0] == "(dms"
        search_limit = statement[1].tr ")", ""
        search_limit = search_limit.to_i

        search_limit.times do
          ReinforcementStructures.dynamic_mode_switcher
        end

        current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
        current_information = File.read("data/statistics/label/current_information.txt")

        first_odds = 1 / current_probability
        second_odds = 1 / (1 - current_probability)

        puts "#{current_information} is #{first_odds} in favor and #{second_odds} against."
      elsif statement[0] == "(cath"
        symbol      = statement[1]
        description = statement[2]

        offset = statement[3].tr ")", ""
        offset = offset.to_f

        if symbol.nil?
          puts "Error: No Symbol"

          abort
        end

        if description.nil?
          puts "Error: No Description"

          abort
        end

        if offset.nil?
          puts "Error: No Offset"

          abort
        end

        LegacyDSL.cath(symbol, description, offset)

      ##########################################################################################
      #                             Legacy Machine Learning Features                           #
      ##########################################################################################
      # These are the legacy machine learning features while I work on optimizing the way that #
      # they work under the hood.                                                              #
      ##########################################################################################
      elsif statement[0] == "(hlim"
        search_space = statement[1].to_i

        search_space.times do
          LegacyML.hyper_statistics(statement[2], statement[3],
                                    statement[4], statement[5],
                                    statement[6], statement[7])

          ReinforcementStructures.dynamic_mode_switcher
        end
      elsif statement[0] == "(suivi"
        p = File.read("data/statistics/probability/current_probability.txt").to_f

        question1 = statement[1]
        question2 = statement[2]
        question3 = statement[3]
        question4 = statement[4]
        question5 = statement[5].tr ")", ""

        TreeStructure.inference(p, question1,
                                   question2,
                                   question3,
                                   question4,
                                   question4)
      else
        puts "Erreur: Non fonction"
      end
    end
  end
end
