%% this is to perform the coords flipping post-hoc when required

%% mirror the coords for the time period when the stimulus was flipped
addStim=300 % how many frames the stim was filpped.
       
for whichArena=1:size(arena,2)
    flip_start1 = cs2_start_idx(1); % The stimulus was flipped
    flip_end1 = flip_start1+addStim; % The stimulus flipped period

    % Flip the x-coordinates during the times when the stimulus was flipped
    flipped_data = arena(whichArena).Xtmp(:);
    flipped_data(flip_start1:flip_end1) = 2*arena(whichArena).center(1) - flipped_data(flip_start1:flip_end1);
  
    %  if length(cs2_start_idx)>1
    flip_start2 = cs2_start_idx(2); % The stimulus was flipped again at 900 seconds
    flip_end2 = flip_start2+addStim; % The stimulus was flipped back at 1200 seconds
    flipped_data(flip_start2:flip_end2) = 2*arena(whichArena).center(1) - flipped_data(flip_start2:flip_end2);
    %  end

    arena(whichArena).X = flipped_data;
    arena(whichArena).Y= arena(whichArena).Ytmp(:);
    clearvars flipped_data;
end
