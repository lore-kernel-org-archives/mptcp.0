Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798656826;
	b=fpTnPN0I8U10Mk7lW87RWUABWpe63zO4KryPC4oi6qpTx8HMT1iCpnIfsfplrzah74Y9
	 ChEZ33V8EH7u1E9zMdNate2y6maPVrCH2AzPFAcYK0VTNRdzZIlEpA0jcivPTy3FvF+6n
	 c8CUCiJALeXv4/wS8BWROA1rorS4zhqkpCuVKOquHYwZNVvosFdTjM+fP93tR5Akijt6+
	 1hjbdEqc3bWjCZRK0bWP3iUUwdHICRVbd6Hk9R0QBq1byJIF+gnQ20B6VT7eQrP4dcBw3
	 eeSgKJkgwjWWlGBF/AG812f+1Wbh9Eg262YB8funFy/fg0OBRxS87vq1uuo5ea+JXMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=n/DE6+IB85ZwGB9RgkTJaEC0eUqxGa8jdOubuarJpZc=;
	b=YbFf08Y+tA/G2lnJLcplh2s7xQ0v+nrduhPjFa0YqmzFnBK4LeYxAzu8b/vnCqq1zAKJ
	 OriVe9g0B2K6NnCRfzf7Cj3WTox0mjx24pkpqNXNSOU6djFRCX39RkNHoeNQAc9GLyWLM
	 lSNyaYUsiS58dGdRaUEi33l1AkWKrP/pwje9V9WGaXh0x6e3sRfrEJmouRwp1pg59lOBV
	 0Nh00AQXCjuBiSfwIZnrQf3T//juc1KNnIyzRUv0H4nwUuhb35UwFAcM7go4Wf5f3WibZ
	 TmhUl3wO9Y+e3C87zS4prpWDDP1oxZVClea34FscY14ZMiQZO/z5Rb9/Wa9geCIi7lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6s87Vn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C63A606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C63A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6s87Vn6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f24950ad78so3002598b3a.0
        for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 10:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798656826; cv=none;
        d=google.com; s=arc-20260327;
        b=rjfJv7GWK/I0ppfLET/D6vJ78YHEDFEyCqvAH8eNiDHic4C1VKmcqh/CWn6gVDmy10
         LPPwjY3AAo1ItZydc48j0hlmdsH7Ldddyx2R/vZNsm5gTjzl/+vT7TUWJda1aQ8vsskx
         lIQaHRc8MqadYiqKnsQZ7Cbi7P/+Pw+7mvO7D8Khxal/8xWDZgLkjBm0rxmcDbmPfpE2
         39Q/4ZtP+aDPXyFp/cRCcr6ZexMIPzF98praojUXGLheuGCvMua1fP/HQ4GBqlQSc7H+
         lH6rCVLrFrpy4WJvqLE+jICerRGJD6JmK5X94tiyo18ZWCTQIV1BQtcCzFOWPe0vqPMn
         BQXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=n/DE6+IB85ZwGB9RgkTJaEC0eUqxGa8jdOubuarJpZc=;
        fh=nP910eg46cVlBNxUHlbriWBTGqShNF5/nSJNyVGu/Tc=;
        b=hSQ6G0N9radpYtWLRn2jLYUPX6O/cscFpVg6YbXwFWoE6PiV+gddm9waio021zstvn
         SMgtK8AGd8nKlP1WB2G20pQbB4KE/xEcC3qPxBMGn1o+GanPDpCOoW1Bxwi+KsOP62iw
         OUkUN3Wh3LLr/VlwXCyEZ9qkKZYkcjfW37yASQJFCNIeJ/+pju0+Nc0bXNSiFKWHgBi7
         At9/P4pDIPW7FEtW/gM1OtgXb5Z7oq5KUrv/R26FXjcckFEkFLG4ELOwHiGzYVq2OLTe
         J5T+qT4yzVxflLZ6XucXSoyWxPxBic3XlD61P04eQUFy9l2Ip+zXNdZqtaU8mQ4N+GWX
         h9Wg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656826; x=1799261626; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n/DE6+IB85ZwGB9RgkTJaEC0eUqxGa8jdOubuarJpZc=;
        b=C6s87Vn6JML3xHDyBe6t812IAHHAGl86aRTcJq73oGyNPleGiqPhBQI/vLlXvsY+xt
         ZA+6n4LEXi9eAdRSkXclJultqoNtJCfo0p4m2YriFV29l71OENQHtpr2PJBl34wSER2I
         q/JdShNXwRjKezH4PVFCzadLS7TG951kN/VvT3flALJLFbamd8pSU2lkfsfOOPsc7Jpw
         D1rGk9669lYXQDse/2U0RPhRXVr9uMyU76sSHaOOiKKuc7qDBopY4JIO5EjenIwcJcq4
         fUNWkTp7Fb94Y3bolWhijF3itOq7tS1DKhL7b/suKuQo8pgBMtDUCTVXkBHOt+VITZoD
         eyQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656826; x=1799261626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/DE6+IB85ZwGB9RgkTJaEC0eUqxGa8jdOubuarJpZc=;
        b=Squ/Z5kEZV+yHBwK4wiXPBXfFPYOG7SdLJkF8RzcZ+dnWRMLLV0MV2a6DcSiNgA7W/
         BoMxeAaEc5GEp9O/0JCkrDfYcD1B0nWJm8XA2TC1h8JAY5PH2DKuzleU8vHfhvzg3aOH
         cGcNfjzVS8pyTWcUOH4orccvmfMFML3iVQg/jNBbwCpoL3i1UGCkA4osv7VXV6kE4zPP
         S9rs+fAErVSXO/UVFUUaKWrw8pWWWrWOk+UaxDx44RJ3vQMvqfuZfaaT07uPIDOS+Zjj
         1Mu/JxQBhP9iYjyxFzFCLEVBYyC/Nzt7x+mRsbreHEdnu3tFm1J7EjZxlZfxB7m9N9G4
         XiVQ==
X-Gm-Message-State: AB4q+uFgZIPw5NXS2zv3zp5rC7UL3sUbSWUzt0Sr1o7e0dsU4bbA8FYd
	y+idPy0OGFKiYwUH4VWxAv0aN5iJWYWSYJJxd3/ky7Ahrecj4tfHK7by19NsVx6oxNr2aRHn7/f
	FMnvghqUJxXmJyffnfXBBVuPPwXz/4EfQCtMF
X-Gm-Gg: AZFdTZcRvK9GPqsXhjeJjKBUJjfJzRpulc4XG9WQZD0O8/RZvmsjXTf+7AMSJJ+V96q
	LaogQj/jvuvogXuVFWyn7DVKo3wa3iV5hAxBp2JtjUI4tSYdR58Pp/9GtvxFJehGES90/QAQgcp
	xwzZlEdll+U19oEdHq4axNGLsIjpcPeUmEb+Dwl5FFz8KRhNi7yu3QsBDAyRNADTFEMNvotdJfL
	OR9Scpvj4KgXQSdvcV/zj4RcnWwEYhMc8RcgzJ7AQ+omii0j7+7At2nn4jnOIPqmUf02Z6htxtX
	PzGl4YhYfrxz6osvActhezoYVzEXiCN2JZ+wpmb6v4TWQDpKlTQ80M6oCRhx+7Hy8EARDvjz+jZ
	ICDVXZXFVX5sO/7HEJz3eq22V/dmPHxkeNgTeEatsffhzickTSZ+z2IqyajZcGSsmHpZ0eJOlNF
	itvquHOGdB++3J5X9X5djhLCcLqqoV0vhaQVd/
X-Received: by 2002:a05:6a00:18aa:b0:89a:19ae:10e7 with SMTP id
 d2e1a72fcca58-8f274dc5ad1mr23115832b3a.42.1798656825657; Wed, 30 Dec 2026
 10:53:45 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
From: Pierre-Yves Le Borgne <pylaterreur@gmail.com>
Date: Wed, 30 Dec 2026 18:53:34 +0000
X-Gm-Features: Aa3M54pFOJb5dFSDVRLnaZ7m6e_O4H_6x-61IIGBvLS6pPJnvyyJIjnT4r0gttY
Message-ID: <CAAMWHGGyUjEN_qYMK5nk6rF6q5BLbynOSdBcN_nVx260021jbA@mail.gmail.com>
Subject: Re: [PATCH mptcp-net v2 0/8] mptcp: do not drop small skbs already
 acked by TCP
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Cc: MPTCP Linux <mptcp@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Tested-by: Pierre-Yves Le Borgne <pylaterreur@gmail.com>

Le mer. 30 d=C3=A9c. 2026 =C3=A0 09:12, Matthieu Baerts (NGI0)
<matttbe@kernel.org> a =C3=A9crit :
>
> Since v7.3, when the receive buffer of an MPTCP socket is full, the new
> data is dropped, while it has already been acked by the subflows: it can
> only be recovered by MPTCP-level retransmissions, which is slow. Small
> skbs use a lot more memory than what the announced window accounts for:
> they can fill the buffer well before the end of this window, e.g. when
> the reader is paused, or when the paths have different latencies. The
> transfer is then stuck for seconds, or even minutes.
>
> This issue has been reported on GitHub, with a VPN over MPTCP. The other
> issues have been found while validating and reviewing the fixes, and a
> related patch from Lin Lei.
>
> - Patches 1-2: grow the receive buffer before dropping data, as TCP
>   does, and accept more small skbs in the backlog. The first one is the
>   fix suggested on GitHub. Fixes for v7.3.
>
> - Patch 3: with checksums, avoid a warning, and acked data not being
>   freed, after a retransmission. A fix for v7.1.
>
> - Patch 4: wake up a reader using SO_RCVLOWAT when no more data can be
>   received, not to be stuck. A fix for v6.7.
>
> - Patch 5: give the receive buffer of the MPTCP socket to the new
>   subflows: the ones joining late, e.g. for a handover, could be limited
>   to a small window until the end of the connection. A fix for v5.9, but
>   not urgent: for mptcp-next.
>
> - Patches 6-7: with checksums, avoid an ignored DATA_ACK, and a late
>   DATA_FIN, after a retransmission. Fixes for v7.1, but not urgent: for
>   mptcp-next.
>
> - Patch 8: resend several small messages at once. Data can still be
>   dropped when the buffer cannot grow, e.g. with SO_RCVBUF, or under
>   memory pressure: this helps to recover a lot faster. For mptcp-next.
>
> Link: https://github.com/multipath-tcp/mptcp_net-next/issues/651
> Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> ---
> Changes in v2:
> - Patch 1: fix a slow bulk transfer after having received small skbs.
> - Patch 2: new, the backlog was also dropping small skbs.
> - Patch 3: only the notes have been updated.
> - Patch 4: also wake up the reader when data is dropped.
> - Patch 5: new, for an issue found while reviewing a patch from Lin Lei.
> - Patches 6-7: new, for other issues with checksums and retransmissions.
> - Patch 8: free the acked part of a fragment not fully sent.
> - Link to v1: https://patch.msgid.link/20261228-mptcp-rcv-small-skbs-v1-0=
-1975cdfb2435@kernel.org
>
> ---
> Matthieu Baerts (NGI0) (7):
>       mptcp: don't drop small skbs in the backlog
>       mptcp: csum: update the send head after a rtx
>       mptcp: fix SO_RCVLOWAT hangs with small skbs
>       [mptcp-next] mptcp: propagate rcvbuf to new subflows
>       [mptcp-next] mptcp: csum: update snd_nxt before a rtx
>       [mptcp-next] mptcp: csum: send the DATA_FIN after a rtx
>       [mptcp-next] mptcp: merge small writes with data already sent
>
> Pierre-Yves Le Borgne (1):
>       mptcp: grow rcvbuf before dropping data
>
>  net/mptcp/options.c  |   1 +
>  net/mptcp/protocol.c | 109 ++++++++++++++++++++++++++++++++++++---------=
------
>  net/mptcp/protocol.h |  25 +++++-------
>  3 files changed, 88 insertions(+), 47 deletions(-)
> ---
> base-commit: b9ec3d23740e087b79ac413204ba95bdd168c478
> base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
> change-id: 20261228-mptcp-rcv-small-skbs-5e79c9976c28
>
> Best regards,
> --
> Matthieu Baerts (NGI0) <matttbe@kernel.org>
>


--=20
Pierre-Yves Le Borgne
