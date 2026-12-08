#!/usr/bin/env bash
debug_yn=n
[[ "$1" == "-d" ]] && { debug_yn=y; shift; }
[[ "${CLI_DEBUG^^}" == "TRUE" ]] && debug_yn=y

C_CYA="\x1b[96m" C_GRE="\x1b[92m" C_MAG="\x1b[95m" C_WHI="\x1b[97m" C_DEF="\x1b[0m"

# param 1 - actual number of parameters
# param 2 - required number of parameters
# param 3 - incorrect parameters message
check_params() {
  [[ "$1" < "$2" ]] && { echo -e "$3"; exit; }
}

print_command() {
  [[ $debug_yn == y ]] && { echo "COMMAND: $*" | sed 's/"/\"/g'; echo "COMMAND: $*" | sed 's/./-/g'; }
}
section="HELP"

if [[ "$1" == "help" || "$1" == "rhe" ]]; then
   [[ "$1" == "rhe" ]] && shift || shift 1
   usage="\x1b[95mhelp \x1b[96m(rhe)\x1b[97m [filter]\x1b[92m # Show help, optionally filtered by pattern\x1b[0m"
   check_params $# 0 "Usage: $usage"
   
   echo -e "\x1b[95mgenerated:2026-12-08 10:24\x1b[0m"
   echo
   filter="$1"
   if [[ -n "$filter" ]]; then
     # Show all section headers but only matching commands
     while IFS= read -r line; do
       if [[ "$line" =~ ^section= ]]; then
         # Always show section headers
         echo -e "\x1b[92m${line#section=}\x1b[0m"
       elif [[ "$line" =~ usage= ]]; then
         # Show command if it matches the filter
         cmd_line="${line#*usage=}"
         if echo "$cmd_line" | grep -iq "$filter"; then
           echo -e "   $cmd_line"
         fi
       fi
     done < <(egrep "^section=|^   usage=" "$0" | sed 's/\"//g')
   else
     # Show everything
     while IFS= read -r line; do echo -e "${line}${CRESET}"; done < <(egrep "^section=|^   usage=" "$0" | sed "s/.*usage=/   /; s/.*section=/\x1b[92m/; s/\"//g")
   fi
   exit
fi
section="General"

if [[ "$1 $2 $3" == "edit run def" || "$1" == "rerd" ]]; then
   [[ "$1" == "rerd" ]] && shift || shift 3
   usage="\x1b[95medit run def \x1b[96m(rerd)\x1b[97m\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " code $HOME/mjnurse/cli-builder/r.def"
   code $HOME/mjnurse/cli-builder/r.def
   exit
fi
section="MDM"

if [[ "$1 $2" == "start mdm" || "$1" == "rsm" ]]; then
   [[ "$1" == "rsm" ]] && shift || shift 2
   usage="\x1b[95mstart mdm \x1b[96m(rsm)\x1b[97m [streaming|ui|all|k(afka)>|kapp>|shaper]\x1b[92m # kapp starts kafka streaming for the application data source\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " mjn-start-mdm $1"
   mjn-start-mdm $1
   exit
fi

if [[ "$1 $2" == "restart mdm" || "$1" == "rrm" ]]; then
   [[ "$1" == "rrm" ]] && shift || shift 2
   usage="\x1b[95mrestart mdm \x1b[96m(rrm)\x1b[97m [streaming|ui|all|k(afka)>|kapp|shaper]\x1b[92m # kapp starts kafka streaming for the application data source\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " mjn-stop-mdm; mjn-start-mdm $1"
   mjn-stop-mdm
   mjn-start-mdm $1
   exit
fi

if [[ "$1 $2" == "halt mdm" || "$1" == "rhm" ]]; then
   [[ "$1" == "rhm" ]] && shift || shift 2
   usage="\x1b[95mhalt mdm \x1b[96m(rhm)\x1b[97m\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " mjn-stop-mdm"
   mjn-stop-mdm
   exit
fi
section="HO Borders"

if [[ "$1 $2" == "start hob" || "$1" == "rsh" ]]; then
   [[ "$1" == "rsh" ]] && shift || shift 2
   usage="\x1b[95mstart hob \x1b[96m(rsh)\x1b[97m\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " docker compose -f $HOME/ho-borders-poc/docker/docker-compose-apps.yml up -d"
   docker compose -f $HOME/ho-borders-poc/docker/docker-compose-apps.yml up -d
   exit
fi

if [[ "$1 $2" == "restart hob" || "$1" == "rrh" ]]; then
   [[ "$1" == "rrh" ]] && shift || shift 2
   usage="\x1b[95mrestart hob \x1b[96m(rrh)\x1b[97m\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " docker compose -f $HOME/ho-borders-poc/docker/docker-compose-apps.yml restart"
   docker compose -f $HOME/ho-borders-poc/docker/docker-compose-apps.yml restart
   exit
fi

if [[ "$1 $2" == "halt hob" || "$1" == "rhh" ]]; then
   [[ "$1" == "rhh" ]] && shift || shift 2
   usage="\x1b[95mhalt hob \x1b[96m(rhh)\x1b[97m\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " docker compose -f $HOME/ho-borders-poc/docker/docker-compose-apps.yml down"
   docker compose -f $HOME/ho-borders-poc/docker/docker-compose-apps.yml down
   exit
fi
section="CLI-BUILDER"

if [[ "$1 $2 $3" == "cli build all" || "$1" == "rcba" ]]; then
   [[ "$1" == "rcba" ]] && shift || shift 3
   usage="\x1b[95mcli build all \x1b[96m(rcba)\x1b[97m\x1b[0m"
   check_params $# 0 "Usage: $usage"
   print_command " cd ~/mjnurse/cli-builder; cli-builder *.def"
   cd ~/mjnurse/cli-builder
   cli-builder *.def
   exit
fi

if [[ "$1" == "" ]]; then
  echo "No option passed"
else
  echo "$*: invalid option"
fi
echo "Try "r help" for more information."
