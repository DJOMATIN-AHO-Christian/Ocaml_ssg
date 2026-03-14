(* main.ml *)

let read_file filename =
  let ic = open_in filename in
  let n = in_channel_length ic in
  let s = really_input_string ic n in
  close_in ic;
  s

let write_file filename content =
  let oc = open_out filename in
  output_string oc content;
  close_out oc

let process_markdown content =
  let doc = Omd.of_string content in
  Omd.to_html doc

let apply_template template_str html_content title =
  let s1 = Str.global_replace (Str.regexp_string "{{TITLE}}") title template_str in
  Str.global_replace (Str.regexp_string "{{CONTENT}}") html_content s1

let process_file template_str input_file output_file =
  let content = read_file input_file in
  let html_content = process_markdown content in
  let basename = Filename.basename input_file in
  (* Récupérer le nom de fichier sans extension avec la première lettre en majuscule pour le titre *)
  let title = Filename.remove_extension basename |> String.capitalize_ascii in
  let final_html = apply_template template_str html_content title in
  write_file output_file final_html;
  Printf.printf "Généré : %s\n" output_file

let is_markdown_file filename =
  Filename.check_suffix filename ".md" || 
  Filename.check_suffix filename ".markdown" || 
  Filename.check_suffix filename ".txt"

let ensure_dir_exists dir =
  if not (Sys.file_exists dir) then Sys.mkdir dir 0o755

let generate_site input_dir output_dir template_file =
  ensure_dir_exists output_dir;
  let template_str = read_file template_file in
  let files = Sys.readdir input_dir in
  Array.iter (fun file ->
    let path = Filename.concat input_dir file in
    if not (Sys.is_directory path) && is_markdown_file path then
      let output_file = Filename.concat output_dir ((Filename.remove_extension file) ^ ".html") in
      process_file template_str path output_file
  ) files

let () =
  let input_dir = "content" in
  let output_dir = "public" in
  let template_file = Filename.concat "template" "layout.html" in
  
  ensure_dir_exists input_dir;
  ensure_dir_exists (Filename.dirname template_file);
  ensure_dir_exists output_dir;
  
  if Sys.file_exists template_file then (
    Printf.printf "Démarrage de la génération du site...\n";
    generate_site input_dir output_dir template_file;
    Printf.printf "Génération terminée dans le dossier '%s' !\n" output_dir
  ) else (
    Printf.printf "Le fichier template est introuvable à : %s\n" template_file;
    Printf.printf "Veuillez le créer avec les balises {{TITLE}} et {{CONTENT}}.\n"
  )
