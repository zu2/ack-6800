#
    mes 2, EM_WSIZE, EM_PSIZE

    exp $_m_a_i_n
    pro $_m_a_i_n, 0
    ldc 305419896
    loc 1
    loc 2
    loc 4
    cii
    adu 4
    ldc 305419897
    cms 4
    zeq *1
    loc 1
    cal $fail
    asp 2
1
    cal $far_frame
    lfr 2
    loc 4660
    beq *2
    loc 2
    cal $fail
    asp 2
2
    cal $finished
    end

    pro $far_frame, 262
    loc 4660
    stl -260
    lal -260
    cal $read_word
    asp 2
    lfr 2
    ret 2
    end 262

    pro $read_word, 0
    lol 0
    loi 2
    ret 2
    end 0
