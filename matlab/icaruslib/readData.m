function block = readData(file)

%
%  OUT = readData(FILENAME)
%
%  Reads data from file 'FILENAME' and puts it in the
%  structure OUT.
%  The file is divided into blocks of data.
%  Each block has its 'title' and 'comment'.
%  Everything composed by letters is meant as 'title'.
%  Everything that follows '#%' is meant as 'comment'.
%  Everything that follows '#' is skipped.
%  All the data between two 'title's is one block data.
%
%  The structure OUT is a list of blocks.
%  Each block has 3 items:
%  1. Title: it's the title string
%  2. Comments: it's a list of comment strings
%  3. Data: it's the data matrix
%

%%  file = 'black27.out';

fid = fopen(file);
k = 1;
commCnt = 1;
dataCnt = 1;
status = 0;
block = cell(1);
data_line = [];


while (~feof(fid)),

    line = fgetl(fid);

    if (length(line) & line(1) == '#')
        if (length(line) > 1 & (line(2) == '%' || line(2) == ' '))
            % comment detected
            block{k}{2}{commCnt} = line(3:length(line));
            commCnt = commCnt + 1;
            %else
            % skip
        end
    else
        if (length(line) & size(str2num(line)))
            % data detected
            numerical_data = str2num(line);
            if (dataCnt == 1)
                length_1line = length(numerical_data);                
            end
            if (length(numerical_data) < length_1line)
                data_line(end+1:end+length(numerical_data)) = numerical_data;                
            else
                %block{k}{3}(dataCnt,:) = str2num(line);
                if (dataCnt > 1)
                    block{k}{3}(dataCnt-1,:) = data_line; 
                %else
                    %block{k}{3}(dataCnt,:) = data_line;
                end
                data_line = numerical_data;
                dataCnt = dataCnt + 1;
            end
        else
            if (length(line) & isletter(line(1)))
                % title detected
                if (status)
                    k = k+1;
                    %disp('.');
                    dataCnt = 1;
                    commCnt = 1;
                end
                if (~status) status = 1; end
                block{k}{1} = line;
            else
                if ~isempty(data_line)
                    block{k}{3}(dataCnt-1,:) = data_line;
                end
            end
        end
    end
end

if ~isempty(data_line)
    block{k}{3}(dataCnt-1,:) = data_line;
end

fclose(fid);
