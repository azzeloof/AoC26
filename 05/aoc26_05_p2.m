clear -g

input = "[0->7] [/2] [1] [*8] [1->9] [oct] [*7] [bksp] [3]";
parsed = strsplit(input, " ")
for i = 1:length(parsed)
  tmp = parsed{i};
  parsed{i} = tmp(2:length(tmp)-1);
end

global found;
found = [];

calculate(parsed, 0);
sum(found)

function ret = calculate(instructions, val)
  global found
  vals = [];
  for i = 1:length(instructions)
    ins = instructions{i};
    new = val;
    if ~isnan(str2double(ins))
      new = new * 10 + str2double(ins);
    elseif ins(1)=="*"
      new = new * str2double(ins(2));
    elseif ins(1)=="/"
      new = floor(new / str2double(ins(2)));
    elseif ~isempty(strfind(ins, "->"))
      new = str2double(strrep(num2str(new), ins(1), ins(4)));
    elseif strcmp(ins, "oct")
      new = str2double(dec2base(new, 8));
    elseif strcmp(ins, "bksp")
      tmp = num2str(new);
      if length(tmp) > 0
        new = str2double(tmp(1:end-1));
        if isnan(new)
          new = 0;
        end
      end
    end
    if ~ismember(new, found) && length(num2str(new)) < 5
      found = horzcat(found, new);
      vals = horzcat(vals, new, calculate(instructions, new));
    else
      vals = horzcat(vals, val);
    end
   end
  ret = vals;
end




