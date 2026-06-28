function absPath = psc_path(relPath)
%PSC_PATH Absolute path to a file or folder inside the PSC repository.
%   absPath = psc_path('data/audio/wiatrak_20.wav')
    persistent repoRoot;
    if isempty(repoRoot)
        repoRoot = fileparts(fileparts(mfilename('fullpath')));
    end
    absPath = fullfile(repoRoot, relPath);
end
