%
%  FEEEthesis.cls  2025-04-06  Phuong T. Tran  www.scitechhub.com/ttphg
%
%  INDEX: Faculty of Electrical and Electronics Engineering, Ton Duc Thang University thesis document class
%
%  DESCRIPTION:
%
%    This is a LaTeX document class for Ton Duc Thang University, Faculty of Electrical and Electronics Engineering theses.
%
%  USAGE:
%
%    See http://feee.tdtu.edu.vn for more information%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{thesis}[2025/04/01 Thesis Class v2.2]

\LoadClass[13pt]{report} % Base class with 13pt font size
\RequirePackage[utf8]{inputenc} % For Unicode support
\RequirePackage[T1,T5]{fontenc} % Use T1 font encoding
%\RequirePackage[T1]{fontenc} % Use T1 font encoding
\RequirePackage{iflang}
% Declare options for languages
\DeclareOption{vietnamese}{\PassOptionsToPackage{vietnamese}{babel}}
\DeclareOption{english}{\PassOptionsToPackage{english}{babel}}
\ExecuteOptions{vietnamese} % specify the default language
\ProcessOptions

% Load babel package with specified options
\RequirePackage[english,vietnamese]{babel} % Load babel packages after options are processed

\usepackage{titletoc}
\usepackage{ifthen}
\newcommand{\ifthen}[2]{\ifthenelse{#1}{#2}{}}

% Handling input encoding and language options

% Set margins and spacing
\RequirePackage[top=3.5cm, bottom=3cm, left=3.5cm, right=2cm,headsep=0.5cm,headheight=2cm,footskip=0.5cm]{geometry}
\RequirePackage{setspace} % For line spacing
\RequirePackage{graphicx} % For images
\RequirePackage{hyperref} % For hyperlinks
\RequirePackage{tocbibind} % To include bibliography in TOC
\RequirePackage{datetime2} % Include datetime2 package
\RequirePackage{multicol}
\setlength{\columnsep}{-0.3cm}
\RequirePackage{cite}
\usepackage[round]{natbib}
\RequirePackage{caption}
\usepackage{tocloft}
\usepackage[clearempty]{titlesec}
\usepackage{titletoc}

\newcommand\affiliationtop{%
    \IfLanguageName{english}{TỔNG LIÊN ĐOÀN LAO ĐỘNG VIỆT NAM}{%
   \IfLanguageName{vietnamese}{VIETNAM GENERAL CONFEDERATION OF LABOUR}{}
   }}
   
 \newcommand\institutionname{%
    \IfLanguageName{english}{Trường Đại học Tôn Đức Thắng}{%
   \IfLanguageName{vietnamese}{Ton Duc Thang University}{}
   }}  

\renewcommand\chaptertitlename{%
    \IfLanguageName{english}{Chương}{%
   \IfLanguageName{vietnamese}{Chapter}{%
     }}}  

\renewcommand\chaptername{%
    \IfLanguageName{english}{Chương}{%
   \IfLanguageName{vietnamese}{Chapter}{%
     }}}  

\renewcommand\figurename{%
    \IfLanguageName{english}{Hình}{%
   \IfLanguageName{vietnamese}{Figure}{%
     }}}  

\renewcommand\tablename{%
    \IfLanguageName{english}{Bảng}{%
   \IfLanguageName{vietnamese}{Table}{%
     }}}  
     
 \newcommand\facultyname{%
 	\IfLanguageName{english}{Khoa Điện - Điện tử}{
     \IfLanguageName{vietnamese}{Faculty of Electrical and Electronics Engineering}{}
     }}
 
    \newcommand\advisor{%
     \IfLanguageName{english}{Người hướng dẫn:}{
     \IfLanguageName{vietnamese}{Advisor:}{}
     }}
   
   \newcommand\acknowledgmenttitle{%
     \IfLanguageName{english}{Lời cảm ơn}{
     \IfLanguageName{vietnamese}{Acknowledgment}{}
     }}
   
   \newcommand\cityname{%
     \IfLanguageName{english}{TP. Hồ Chí Minh,}{
     \IfLanguageName{vietnamese}{Ho Chi Minh City,}{}
     }}
   
   \newcommand\ackText{%
     \IfLanguageName{english}{Tôi xin cảm ơn}{
     \IfLanguageName{vietnamese}{I sincerely thank}{}
     }}
   
 \renewcommand\author{%
    \IfLanguageName{english}{Tác giả}{%
   \IfLanguageName{vietnamese}{Author(s)}{}
   }}  
 
 \newcommand\signaturenote{%
    \IfLanguageName{english}{(Ký tên và ghi rõ họ tên)}{%
   \IfLanguageName{vietnamese}{(Sign and write your full-name)}{}
   }} 
   
 \newcommand\sumtitle{%
    \IfLanguageName{english}{Tóm tắt}{%
   \IfLanguageName{vietnamese}{Abstract}{}
   }}     
   
 \newcommand\taskassign{%
    \IfLanguageName{english}{(Trang này dùng để đính kèm Nhiệm vụ Đồ án tốt nghiệp có chữ ký của Giảng viên hướng dẫn.)}{%
   \IfLanguageName{vietnamese}{(This page is used to attach the {\@thesistype} task assignment sheet with the signatures of the advisor, Head of Department, and Dean of Faculty)}{}
   }}
   
 \newcommand\nationalemblem{%
    \IfLanguageName{english}{CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM \\ % Dean signature label
        %\vspace{2cm} % Space for the signature
        Độc lập - Tự do - Hạnh phúc \\ % Dean Name (replace with actual name)
        -------------}{%
   \IfLanguageName{vietnamese}{SOCIALIST REPUBLIC OF VIETNAM \\ % Dean signature label
        %\vspace{2cm} % Space for the signature
        Independence - Freedom - Happiness \\ % Dean Name (replace with actual name)
        -------------}{}
        }}
   
 \newcommand\scheduleplan{%
    \IfLanguageName{english}{Lịch trình làm {\@thesistype}}{%
   \IfLanguageName{vietnamese}{Schedule Plan of {\@thesistype}}{} %default
   }}
 
  \newcommand\studentinfo{%
    \IfLanguageName{english}{Họ tên sinh viên: \dotfill \\
   Lớp: \dotfill	MSSV: \dotfill\\
   Tên đề tài: \dotfill}{%
   \IfLanguageName{vietnamese}{Student's fullname: \dotfill \\
   Class: \dotfill	Student ID: \dotfill\\
   Thesis/project title: \dotfill}{}
   }}
   
 \newcommand\weekordate{%
    \IfLanguageName{english}{Tuần/ngày}{%
   \IfLanguageName{vietnamese}{Week/date}{}
   }}
   
 \newcommand\workload{%
    \IfLanguageName{english}{Khối lượng}{%
   \IfLanguageName{vietnamese}{Workload}{}
   }}
   
   \newcommand\advisorsign{%
    \IfLanguageName{english}{GVHD ký}{%
   \IfLanguageName{vietnamese}{Advisor signature}{}
   }}
   
   \newcommand\completework{%
    \IfLanguageName{english}{Đã thực hiện}{%
   \IfLanguageName{vietnamese}{Completed}{}
   }}
   
   \newcommand\tobedone{%
    \IfLanguageName{english}{Đang thực hiện}{%
   \IfLanguageName{vietnamese}{To be done}{}
   }}
   
   \newcommand\progresseval{%
    \IfLanguageName{english}{Đánh giá tiến độ 50\%}{%
   \IfLanguageName{vietnamese}{50\% progressive evaluation}{}
   }}
   
   \newcommand\completepercent{%
    \IfLanguageName{english}{Đánh giá khối lượng hoàn thành ...... \%}{%
   \IfLanguageName{vietnamese}{Percentage of completion: ..........}{}
   }}        
   
   \newcommand\middecision{%
    \IfLanguageName{english}{được tiếp tục/không tiếp tục thực hiện {\@thesistype}}{%
   \IfLanguageName{vietnamese}{can continue/ cannot continue the {\@thesistype}}{}
   }}
   
   \newcommand\submitthesis{%
    \IfLanguageName{english}{Nộp {\@thesistype}}{%
   \IfLanguageName{vietnamese}{Submit {\@thesistype}}{}
   }}
   
   \newcommand\completioneval{%
    \IfLanguageName{english}{Đã hoàn thành……..\% {\@thesistype}}{%
   \IfLanguageName{vietnamese}{Completed……..\% of {\@thesistype}}{}
   }}
   
   \newcommand\finaldecision{%
    \IfLanguageName{english}{được bảo vệ/không được bảo vệ {\@thesistype}}{%
   \IfLanguageName{vietnamese}{can defend/ cannot defend the {\@thesistype}}{}
   }}
   
     \newcommand\samplesum{%
    \IfLanguageName{english}{Trong đề tài này, tác giả nghiên cứu và phân tích các yếu tố ảnh hưởng đến hiệu suất của mạng truyền tải không dây. \\
       Đây là nơi cung cấp tổng quan về nội dung của đồ án cũng như các kết quả chính đạt được trong quá trình thực hiện.\\
        \dotfill\\ }{%
   \IfLanguageName{vietnamese}{In this thesis, the author studies and analyzes the factors that influence the performance of wireless communication networks. \\
       This abstract provides the summary of the project contents as well as the main results that are obtained from the project.\\
        \dotfill\\ }{}
        }}

 \newcommand\abbreviationtitle{%
    \IfLanguageName{english}{Danh mục các chữ viết tắt}{%
   \IfLanguageName{vietnamese}{List of Abbreviations}{}
   }}
 
\addto\captionsenglish{
 \renewcommand\bibname{%
    \IfLanguageName{english}{Tài liệu tham khảo}{%
   \IfLanguageName{vietnamese}{References}{}
   }}}

\addto\captionsvietnamese{
 \renewcommand\bibname{%
    \IfLanguageName{english}{Tài liệu tham khảo}{%
   \IfLanguageName{vietnamese}{References}{}
   }}}
   
\addto\captionsenglish{
 \renewcommand\refname{%
    \IfLanguageName{english}{Tài liệu tham khảo}{%
   \IfLanguageName{vietnamese}{References}{}
   }}}

\addto\captionsvietnamese{
 \renewcommand\refname{%
    \IfLanguageName{english}{Tài liệu tham khảo}{%
   \IfLanguageName{vietnamese}{References}{}
   }}}
    
 \newcommand\pageprefix{%
    \IfLanguageName{english}{Trang}{%
   \IfLanguageName{vietnamese}{Page}{}
   }}    

 \newcommand\chapteronetitle{%
    \IfLanguageName{english}{Giới thiệu đề tài}{%
   \IfLanguageName{vietnamese}{Introduction}{}
   }}    

\addto\captionsenglish{
\renewcommand\appendixname{%
    \IfLanguageName{english}{Phụ lục}{%
   \IfLanguageName{vietnamese}{Appendix}{}
   }}}    

\addto\captionsvietnamese{
\renewcommand\appendixname{%
    \IfLanguageName{english}{Phụ lục}{%
   \IfLanguageName{vietnamese}{Appendix}{}
   }}}
         
   \newcommand\appendixheader{%
    \IfLanguageName{english}{{\@thesistype} - Phụ lục}{%
   \IfLanguageName{vietnamese}{{\@thesistype} - APPENDIX}{}
   }}
   
   \newcommand\appendixpref{%
    \IfLanguageName{english}{PL}{%
   \IfLanguageName{vietnamese}{A}{}
   }}
   
   \newcommand\thesistypeText{\@thesistype}
   \newcommand\thesistitleText{\@thesistitle} 

\addto\captionsvietnamese{ 
   \renewcommand\figurename{%
    \IfLanguageName{english}{Hình}{%
   \IfLanguageName{vietnamese}{Figure}{}
  }}
  \renewcommand\tablename{%
    \IfLanguageName{english}{Bảng}{%
   \IfLanguageName{vietnamese}{Table}{}
  }}
  \renewcommand{\contentsname}{%
    \IfLanguageName{english}{\textbf{\MakeUppercase{Mục lục}}}{
    \IfLanguageName{vietnamese}{\textbf{\MakeUppercase{Table of Contents}}}{}
    }}
    \renewcommand{\listfigurename}{%
    \IfLanguageName{english}{\textbf{\MakeUppercase{Danh mục hình vẽ}}}{
    \IfLanguageName{vietnamese}{\textbf{\MakeUppercase{List of Figures}}}{}
    }}
    \renewcommand{\listtablename}{%
    \IfLanguageName{english}{\textbf{\MakeUppercase{Danh mục bảng biểu}}}{
    \IfLanguageName{vietnamese}{\textbf{\MakeUppercase{List of Tables}}}{}
    }}
  }

\addto\captionsenglish{ 
   \renewcommand\figurename{%
    \IfLanguageName{english}{Hình }{%
   \IfLanguageName{vietnamese}{Fig. }{}
  }}
  \renewcommand\tablename{%
    \IfLanguageName{english}{Bảng }{%
   \IfLanguageName{vietnamese}{Table }{}
  }}
  \renewcommand{\contentsname}{%
    \IfLanguageName{english}{\textbf{\MakeUppercase{Mục lục}}}{
    \IfLanguageName{vietnamese}{\textbf{\MakeUppercase{Table of Contents}}}{}
    }}
    \renewcommand{\listfigurename}{%
    \IfLanguageName{english}{\textbf{\MakeUppercase{Danh mục hình vẽ}}}{
    \IfLanguageName{vietnamese}{\textbf{\MakeUppercase{List of Figures}}}{}
    }}
    \renewcommand{\listtablename}{%
    \IfLanguageName{english}{\textbf{\MakeUppercase{Danh mục bảng biểu}}}{
    \IfLanguageName{vietnamese}{\textbf{\MakeUppercase{List of Tables}}}{}
    }}
  }  
  
    % This is texte.tex
% it defines various texts and their translations
% called up with documentstyle options
\def\switcht@albion{%
\def\abstractname{Abstract}%
\def\ackname{Acknowledgements}%
\def\andname{and}%
\def\bibname{References}%
\def\lastandname{, and}%
\def\appendixname{Appendix}%
\def\chaptername{Chapter}%
\def\claimname{Claim}%
\def\conjecturename{Conjecture}%
\def\contentsname{Contents}%
\def\corollaryname{Corollary}%
\def\definitionname{Definition}%
\def\emailname{e-mail}%
\def\examplename{Example}%
\def\exercisename{Exercise}%
\def\forewordname{Foreword}%
\def\keywordname{{\bf Key words:}}%
\def\indexname{Index}%
\def\lemmaname{Lemma}%
\def\contriblistname{List of Contributors}%
\def\listfigurename{List of Figures}%
\def\listtablename{List of Tables}%
\def\mailname{{\it Correspondence to\/}:}%
\def\noteaddname{Note added in proof}%
\def\notename{Note}%
\def\partname{Part}%
\def\prefacename{Preface}%
\def\problemname{Problem}%
\def\proofname{Proof}%
\def\propertyname{Property}%
\def\propositionname{Proposition}%
\def\questionname{Question}%
\def\remarkname{Remark}%
\def\seename{see}%
\def\solutionname{Solution}%
\def\subclassname{{\it Subject Classifications\/}:}%
\def\theoremname{Theorem}}
\switcht@albion
% Names of theorem like environments are already defined
% but must be translated if another language is chosen
%
% Vietnamese section
\def\switcht@vietnamese{\svlanginfo
 \def\abstractname{Tóm tắt}%
 \def\ackname{Lời cảm ơn}%
 \def\andname{và}%
 \def\lastandname{ và}%
 \def\claimname{Phát biểu}%
 \def\conjecturename{Giả thiết}%
 \def\contentsname{Mục lục}%
 \def\corollaryname{Hệ quả}%
 \def\definitionname{Định nghĩa}%
 \def\emailname{e-mail}%
 \def\examplename{Ví dụ}%
 \def\exercisename{Bài tập}%
 \def\forewordname{Lời nói đầu}%
 \def\keywordname{{\bf Từ khóa}}%
 \def\indexname{Chỉ mục}%
 \def\lemmaname{Bổ đề}%
 \def\contriblistname{Danh sách tác giả}%
 \def\mailname{{\it Tác giả liên hệ:\/}:}%
 \def\notename{Nhận xét}%
 \def\partname{Phần}%
 \def\prefacename{Lời giới thiệu}%
 \def\problemname{Vấn đề}%
 \def\proofname{Chứng minh}%
 \def\propertyname{Đặc tính}%
%\def\propositionname{Proposition}%
 \def\questionname{Câu hỏi}%
 \def\remarkname{Nhận xét}%
 \def\seename{xem}%
 \def\solutionname{Đáp án}%
 \def\subclassname{{\it Phân nhóm chủ đề\/}:}%
 \def\theoremname{Định lý}%
}

\renewcommand{\cftchapfont}{\scshape}
\renewcommand{\cftsubsecfont}{\normalfont\itshape}
\renewcommand{\cftsecfont}{\normalfont\bfseries}
\setlength\cftchapindent{0pt}
\setlength\cftsecindent{0pt}
\setlength\cftsubsecindent{4pt}
\renewcommand{\cfttoctitlefont}{\hspace*{\fill}\normalfont\bfseries\fontsize{16}{16}\selectfont \MakeUppercase}
\renewcommand{\cftaftertoctitle}{\hspace*{\fill}}
\renewcommand{\cftchapdotsep}{\cftdotsep}
%\renewcommand{\cftchapleader}{\normalfont\cftdotfill{\cftchapdotsep}}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
%\renewcommand{\cftaftertoctitle}{\hfill}
\renewcommand\cftchapafterpnum{\vskip 6pt} % for spacing after each entry
\renewcommand\cftsecafterpnum{\vskip 6pt} % for spacing after each entry
\renewcommand\cftsubsecafterpnum{\vskip 6pt} % for spacing after each entry
\renewcommand\cftsubsubsecafterpnum{\vskip 6pt} % for spacing after each entry
\setlength{\cftbeforetoctitleskip}{0in}

\renewcommand{\cftloftitlefont}{\normalfont\bfseries\fontsize{16}{16}\selectfont\MakeUppercase\hfill}
\renewcommand{\cftafterloftitle}{\hfill}
\renewcommand{\cftfigleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cfttableader}{\cftdotfill{\cftdotsep}}
\setlength{\cftbeforeloftitleskip}{0in}
\setlength\cftbeforefigskip{\cftbeforechapskip} % for spacing after each entry

\renewcommand{\cftlottitlefont}{\normalfont\bfseries\fontsize{16}{16}\selectfont\MakeUppercase\hfill}
\renewcommand{\cftafterlottitle}{\hfill}
\setlength{\cftbeforelottitleskip}{0in}
\setlength\cftbeforetabskip{\cftbeforechapskip} % for spacing after each entry

\renewcommand\normalsize{%
  \fontsize{13}{15}\selectfont % Set default normal text size to 13 pt
}

%====================================================================================
% Use 1.5 line spacing
\onehalfspacing

% Title and Author information
\newcommand{\thesistitle}[1]{\def\@thesistitle{#1}}
\newcommand{\thesisauthor}[1]{\def\@thesisauthor{#1}}
\newcommand{\thesisauthorID}[1]{\def\@thesisauthorID{#1}}
\newcommand{\thesistype}[1]{\def\@thesistype{#1}}  % Thesis type
\newcommand{\thesismajor}[1]{\def\@thesismajor{#1}}  % Major
\newcommand{\thesislocationdate}[1]{\def\@thesislocationdate{#1}}  % Location and date
\newcommand{\advisorname}[1]{\def\@advisorname{#1}}  % Advisor name


% Define commands for current day, month, and year
\newcommand{\currentday}{\number\day}
\newcommand{\currentmonth}{\number\month} % Get the full month name
\newcommand{\currentyear}{\number\year}

% Command to output the formatted date
\newcommand{\formatteddate}{%
     \IfLanguageName{english}{ngày \currentday\ tháng \currentmonth\ năm \currentyear}{
     \IfLanguageName{vietnamese}{date \currentday\ month \currentmonth\ year \currentyear}{}
     }}

% Customize figure and table caption formats
\DeclareCaptionFormat{myformat}{\fontsize{10}{12}\selectfont#1#2#3}
\captionsetup{format=myformat}
\captionsetup[figure]{font=bf, labelformat=simple, labelsep=period, justification=centering} % Adjust figure captions
\captionsetup[table]{font=bf, labelformat=simple, labelsep=period, justification=centering} % Adjust table captions

%\makeatletter
% Define a new title command
\newcommand{\mytitle}{%
  \begin{titlepage}
    \centering
    \vspace*{0cm} % No space from top to align with the top page
    {\normalfont\fontsize{14}{14}\selectfont \MakeUppercase{\affiliationtop} \par} % Line 1
%    \if@english
%    {\normalfont\fontsize{14}{14}\selectfont \MakeUppercase{VIETNAM GENERAL CONFEDERATION OF LABOR} \par} % Line 1
%    \fi
%    
    %\vspace{0.2cm}
    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\institutionname} \par} % Line 2
    %\vspace{0.2cm}
    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\facultyname} \par} % Line 3
    \vspace{1cm} % Space before the logo

    \includegraphics[width=0.25\textwidth]{logo_transparent.png} % Fixed logo file name
    \vspace{1.5cm} % Space before author info

    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\@thesisauthor} \par} % Centered student name
    \vspace{1.5cm}

    {\bfseries\fontsize{24}{24}\selectfont \MakeUppercase{\@thesistitle} \par} % Centered thesis title
    \vspace{2cm}

    {\bfseries\fontsize{22}{22}\selectfont \MakeUppercase{\@thesistype} \\ \MakeUppercase{\@thesismajor} \par} % Thesis type and major
    
    \vspace{\fill} % Push to bottom
    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\@thesislocationdate} \par} % Location and date
  \end{titlepage}
}

% New command for the second title page
\newcommand{\mysecondtitle}{%
  \begin{titlepage}
    \centering
    \vspace*{0cm} % No space from top to align with the top page

{\normalfont\fontsize{14}{14}\selectfont \MakeUppercase{\affiliationtop} \par} % Line 1
    %\vspace{0.2cm}
    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\institutionname} \par} % Line 2
    %\vspace{0.2cm}
    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\facultyname} \par} % Line 3
    \vspace{0.5cm} % Space before the logo

    \includegraphics[width=0.25\textwidth]{logo_transparent.png} % Fixed logo file name
    \vspace{1cm} % Space before author info

    % Student's Name and ID
    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\@thesisauthor} - \MakeUppercase{\@thesisauthorID} \par} % Student Name and ID
    \vspace{1cm}

    {\bfseries\fontsize{24}{24}\selectfont \MakeUppercase{\@thesistitle} \par} % Centered thesis title
    \vspace{1.5cm}

    {\bfseries\fontsize{22}{22}\selectfont \MakeUppercase{\@thesistype} \\ \MakeUppercase{\@thesismajor} \par} % Thesis type and major
    \vspace{1cm}
    
    {\bfseries\fontsize{14}{14}\selectfont {\advisor} \\ \MakeUppercase{\@advisorname} \par}
        
    \vspace{\fill} % Push to bottom
    {\bfseries\fontsize{14}{14}\selectfont \MakeUppercase{\@thesislocationdate} \par} % Location and date
  \end{titlepage}
}

% Redefine \maketitle to use mytitle
\renewcommand{\maketitle}{%
  \mytitle % First title page
  \clearpage % Ensure there is a page break
  \mysecondtitle % Second title page
}%\renewcommand{\maketitle}{\mysecondtitle}

%% New command for Commitment page
\newcommand{\commitment}{%
\IfLanguageName{english}{
 \clearpage % Start on a new page
%  \begin{center}
%    {\bfseries\fontsize{16}{16}\selectfont \MakeUppercase{LỜI CẢM ƠN} \par} % Title in bold Times New Roman, size 16
%  \end{center}
 \vspace{1cm} % Add some vertical space
%
{\normalfont\fontsize{13}{15}\selectfont % Normal text in Times New Roman, size 13
%%    % Your commitment text goes here...
%Công trình được hoàn thành tại Trường Đại học Tôn Đức Thắng.\\
Cán bộ hướng dẫn khoa học:  \dotfill\\
\begin{flushright}
\parbox[c]{\dimexpr\linewidth-15em}{\dotfill}\\ % Center the author text relative to the line width
\parbox[c]{\dimexpr\linewidth-15em}{\centering\textit{(Ghi rõ học hàm, học vị, họ tên và chữ ký)}}\\ % Center the author text relative to the line width
\end{flushright}
\vspace{1cm}
{\@thesistype} được bảo vệ tại \textbf{Hội đồng đánh giá {\@thesistype} của {\institutionname}} vào ngày… /…/……\\
\vspace{0.5cm}
\newline
Xác nhận của Chủ tịch Hội đồng đánh giá {\@thesistype} và Trưởng Khoa quản lý chuyên ngành sau khi nhận {\@thesistype} đã được sửa chữa (nếu có).\\
\vspace{1cm}
}
\begin{multicols}{2}
    \begin{flushleft}
        \centering
        \textbf{CHỦ TỊCH HỘI ĐỒNG} \\ % Advisor signature label
        \vspace{2cm} % Space for the signature
        ........................................... \\ % Advisor Name
    \end{flushleft}
    \begin{flushright}
    \centering
        \textbf{TRƯỞNG KHOA} \\ % Dean signature label
        \vspace{2cm} % Space for the signature
        .......................................... \\ % Dean Name (replace with actual name)
    \end{flushright}
\end{multicols}
\clearpage}{ % Finish the commitment page and start a new page}
\IfLanguageName{vietnamese}{
 \clearpage % Start on a new page
%  \begin{center}
%    {\bfseries\fontsize{16}{16}\selectfont \MakeUppercase{LỜI CẢM ƠN} \par} % Title in bold Times New Roman, size 16
%  \end{center}
 \vspace{1cm} % Add some vertical space
%
{\normalfont\fontsize{13}{15}\selectfont % Normal text in Times New Roman, size 13
%%    % Your commitment text goes here...
This thesis was carried out at Ton Duc Thang University.\\
Advisor(s):  \dotfill\\
\begin{flushright}
\parbox[c]{\dimexpr\linewidth-15em}{\dotfill}\\ % Center the author text relative to the line width
\parbox[c]{\dimexpr\linewidth-15em}{\centering\textit{(Title, full name and signature)}}\\ % Center the author text relative to the line width
\end{flushright}
\vspace{1cm}
This {\@thesistype} is defended at the Undergraduate Thesis Examination Committee, which was hold at Ton Duc Thang University on
… /…/……\\
\vspace{0.5cm}
\newline
Confirmation of the Chairman of the Undergraduate Thesis Examination Committee and the Dean of the faculty after receiving the modified thesis (if any).\\
\vspace{1cm}
}
\begin{multicols}{2}
    \begin{flushleft}
        \centering
        \textbf{CHAIRMAN} \\ % Advisor signature label
        \vspace{2cm} % Space for the signature
        ........................................... \\ % Advisor Name
    \end{flushleft}
    \begin{flushright}
    \centering
        \textbf{DEAN OF FACULTY} \\ % Dean signature label
        \vspace{2cm} % Space for the signature
        .......................................... \\ % Dean Name (replace with actual name)
    \end{flushright}
\end{multicols}
\clearpage}{}
}}

% New command for Declaration page
\newcommand{\declaration}{
\IfLanguageName{english}{%
  \clearpage % Start on a new page
  \begin{center}
    {\bfseries\fontsize{16}{16}\selectfont \MakeUppercase{CÔNG TRÌNH ĐƯỢC HOÀN THÀNH TẠI TRƯỜNG ĐẠI HỌC TÔN ĐỨC THẮNG} \par} % Title in bold Times New Roman, size 16
  \end{center}
  \vspace{1cm} % Add some vertical space
{\normalfont\fontsize{13}{15}\selectfont
%  {\fontfamily{ptm}\selectfont % Normal text in Times New Roman, size 13
%    \fontsize{13}{15}\selectfont % Set font size and line spacing
%    % Your acknowledgment text goes here...
    Tôi xin cam đoan đây là công trình nghiên cứu của riêng tôi và được sự hướng dẫn khoa học của {\@advisorname}. Các nội dung nghiên cứu, kết quả trong đề tài này là trung thực và chưa công bố dưới bất kỳ hình thức nào trước đây. Những số liệu trong các bảng biểu phục vụ cho việc phân tích, nhận xét, đánh giá được chính tác giả thu thập từ các nguồn khác nhau có ghi rõ trong phần tài liệu tham khảo.\\
\newline
Ngoài ra, trong {\@thesistype} còn sử dụng một số nhận xét, đánh giá cũng như số liệu của các tác giả khác, cơ quan tổ chức khác đều có trích dẫn và chú thích nguồn gốc.\\
\newline
\textbf{Nếu phát hiện có bất kỳ sự gian lận nào tôi xin hoàn toàn chịu trách nhiệm về nội dung {\@thesistype} của mình.} Trường Đại học Tôn Đức Thắng không liên quan đến những vi phạm tác quyền, bản quyền do tôi gây ra trong quá trình thực hiện (nếu có).}
\vspace{1cm}
 % Add more text as needed
    \begin{flushright}
    \textit{TP. Hồ Chí Minh, \formatteddate} \\
    \parbox[c]{\dimexpr\linewidth-16em}{\centering\textit{Tác giả}}\\ % Center the author text relative to the line width
\parbox[c]{\dimexpr\linewidth-16em}{\centering\textit{(Ký tên và ghi rõ họ tên)}}\\ % Center the author text relative to the line width
  \end{flushright}
    \clearpage % Finish the acknowledgment page and start a new page
}{
\IfLanguageName{vietnamese}{
  \clearpage % Start on a new page
  \begin{center}
    {\bfseries\fontsize{16}{16}\selectfont \MakeUppercase{DECLARATION OF AUTHORSHIP} \par} % Title in bold Times New Roman, size 16
  \end{center}
  \vspace{1cm} % Add some vertical space
{\normalfont\fontsize{13}{15}\selectfont
%  {\fontfamily{ptm}\selectfont % Normal text in Times New Roman, size 13
%    \fontsize{13}{15}\selectfont % Set font size and line spacing
%    % Your acknowledgment text goes here...
    I hereby declare that this thesis was carried out by myself under the guidance and supervision of {\@advisorname}; and that the work and the results contained in it are original and have not been submitted anywhere for any previous purposes. The data and figures presented in this thesis are for analysis, comments, and evaluations from various resources by my own work and have been duly acknowledged in the reference part.\\
\newline
In addition, other comments, reviews and data used by other authors, and organizations have been acknowledged, and explicitly cited.\\
\newline
\textbf{I will take full responsibility for any fraud detected in my {\@thesistype}.} Ton Duc Thang University is unrelated to any copyright infringement caused on my work (if any).}
\vspace{1cm}
 % Add more text as needed
    \begin{flushright}
    \textit{Ho Chi Minh City, \formatteddate} \\
    \parbox[c]{\dimexpr\linewidth-16em}{\centering\textit{Author}}\\ % Center the author text relative to the line width
\parbox[c]{\dimexpr\linewidth-16em}{\centering\textit{(signature and full name)}}\\ % Center the author text relative to the line width
  \end{flushright}
    \clearpage % Finish the acknowledgment page and start a new page
}{}%
}}

% Customize chapters and sections
%\renewcommand\chapter{\cleardoublepage\thispagestyle{plain}\global\@topnum\z@ \@afterindentfalse \secdef\@chapter\@schapter}
\renewcommand\section{\@startsection {section}{1}{\z@}
  {-3.5ex \@plus -1ex \@minus -.2ex}
  {2.3ex \@plus.2ex}
  {\normalfont\Large\bfseries}}

% Titlesec customization for headings
\titleformat{\chapter}[hang]
  {\normalfont\bfseries\centering\fontsize{14}{16}\selectfont} % Formatting for chapter titles
  {\MakeUppercase{\chaptertitlename{ }} \thechapter.} % Chapter number
  {1em} % No space between chapter number and title
  {\normalfont\bfseries\fontsize{14}{16}\selectfont\MakeUppercase} % Title formatting to uppercase

\titleformat{\section}
  {\normalfont\bfseries\fontsize{13}{15}\selectfont} % Section title format
  {\thechapter.\thesection.} % Section number format
  {0.5em} % Space between number and title
  {} % No additional formatting
  [\titlerule] % Rule below the section title (optional)

\titleformat{\subsection}
 {\normalfont\bfseries\fontsize{13}{15}\selectfont} % Section title format
  {\thesubsection.} % Section number format
  {0.5em} % Space between number and title
  {} % No additional formatting

\titleformat{\figure}
 {\normalfont\bfseries\fontsize{10}{12}\selectfont} % Section title format
  {{\figurename} \thechapter-\thefigure.} % Section number format
  {0.2em} % Space between number and title
  {} % No additional formatting

\titleformat{\table}
 {\normalfont\bfseries\fontsize{10}{12}\selectfont} % Section title format
  {{\tablename} \thechapter-\thetable.} % Section number format
  {0.2em} % Space between number and title
  {} % No additional formatting

\titlecontents{chapter}
[7em] % ie, width of contentslabel + 0.5em
{\normalfont\bfseries}
%{\bigskip}
{\contentslabel[\MakeUppercase\chaptertitlename~\thecontentslabel]{6.5em}\MakeUppercase}%\thecontentslabel
{\hspace*{-6.5em}\MakeUppercase}
{\hfill\contentspage}[\medskip]

\titlecontents{figure}
[7em] % ie, width of contentslabel + 0.5em
{\normalfont\bfseries}
%{\bigskip}
{\contentslabel[\figurename \thecontentslabel.]{5em}}%\thecontentslabel
{\hspace*{-5em}}
{\hfill\contentspage}[\medskip]

\titlecontents{table}
[7em] % ie, width of contentslabel + 0.5em
{\normalfont\bfseries}
%{\bigskip}
{\contentslabel[\tablename\thecontentslabel.]{5em}}%\thecontentslabel
{\hspace*{-5em}}
{\hfill\contentspage}[\medskip]

\def\num@book{%
\renewcommand\theequation{\thechapter.\@arabic\c@equation}%
\renewcommand\thefigure{\thechapter.\@arabic\c@figure}%
\renewcommand\thetable{\thechapter.\@arabic\c@table}%
\@addtoreset{figure}{chapter}%
\@addtoreset{table}{chapter}%
\@addtoreset{equation}{chapter}}

\renewcommand\footnoterule{%
  \kern-3\p@
  \hrule\@width 36mm
  \kern2.6\p@}

\endinput
