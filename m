Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023858;
	b=R3HofZN1UZF5DcHUsi7sedOJ0PKCqYVTfts7GRs02jo6c6lNP87hjShhqY6DFAn+XX9l
	 uGVgtPxx2FFNYJIxFMur+d1uXn7RPt/R1crFxK20yytLvfmv2Hi7E8gjsgCySl3F4Sez5
	 0kgSLw4krQ/HlQr8DNj+FM90ezwprUyt3nBgpOcHFy64Cr8Q5ga2oAsGz1Izw12Io6oOk
	 C4wY7AXbvNJ9Of62dLBwzoxnSW9eq9wqMHm2u9TXTux4ymRmgEizH5GRO1K62OdKKUQ6g
	 7i/WySW4Oj+oPrPaGMuWHtizsA03jBJoQWDXSLBg/ti7bnvEOCC7k7RRrP13CFJf7BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=dfvjG8B7eq0iDWH7I03ARGoWJLyT+Ch8oFyvkI0R7Ok=;
	b=ASshromKp1a+YahTcitT0ppPZkrWqth0EmSD9uJM6AWl1PkcC8YNymlS8+frfTuLazmN
	 nQCPedj8Xv5Q/iBwzC9xfObg6EV9XQ5QBjlTv3s6NgV/VTy54ZhsbkhADUep0xyX69DwT
	 TaTrZFiOlKEUlqbXfMkr9kCUWi454mXBBTaCJDe+SnIrS1x/KQL+Dh55Vgd0rxACseCPP
	 rMsOTtOi9RFaQwS5iC1jUWQaiZNcocrsxYl8fSnHNcRofJik/d/c++8FRsMnsDKs/xSDL
	 jXjOdtigm+VdHAWWvXMM4LRPzUc1Vik6sCjwcmn8/BwK1Ms0OyfiJ5gzrwrGQ8Q+dow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wda1NoBc;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C82C606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 07:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C82C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wda1NoBc
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso7060855b3a.1
        for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 23:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023858; x=1796628658; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dfvjG8B7eq0iDWH7I03ARGoWJLyT+Ch8oFyvkI0R7Ok=;
        b=Wda1NoBcAtY674ewMR9STnHvSLcjlVvDFOpU8ixy9fIOzMLd7Y7L9laCf6spAOQKRM
         /PP4VEXQ/R5tEHg9OpmkSTRnHDjRRG8QDfz+xD6NxixWuCqRzN/ZNbd2NAtZMZNIcvvA
         wbQV40u6EY2/jMFg2zAxnF/+fT9c08RwX7wr/x5Tx/CpuRoCK8XJXIKmdXJExbZNSd+1
         zcfO/sVLttYW4V12AZlNNHk43azhiVmoy+/38svhETrCPdVaWTHuRxbq/Lsk5oAQFPfH
         2aKpixRRhgo0lUHvIYrQEESzgfvUjSbIS1m1gojiEoqc/lv4ghEaYijxrsPTOY6O3rQG
         cucA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023858; x=1796628658;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfvjG8B7eq0iDWH7I03ARGoWJLyT+Ch8oFyvkI0R7Ok=;
        b=uB+yfulEu1tMQd7RtOXNn4NIcg7lVYOYHGRw8I4oduPwqn9+uFL1zjeLN915JA0VuL
         wzDHC354cGZyL9AR6LeNX98AQCiWG3/zusoqll21LfCpZdpoZ2wl+KwIAvCR7v4UCW7s
         ySDQWnm54WjBF+TidrNR6wFdNssjKqD96yfmFyxOL45ncg7tBXSQuQ5e6te6twF4Oaj8
         SLpQWopRrGySz17Mi0umGsTgg+F8kMVrWi6IUHYPPEnTJNmVA+47Fb7w9sj3YRrNrH87
         9ZM7wvg4TrcxiuB1M8ro7PUFIfUBoXLTSTDCxXlc4wZ/IMvn8DfOJ39SWugoq028MRW9
         6WGQ==
X-Gm-Message-State: APuU4Z//zYS+UhrZZ4f7si9S4GlXFOpKBKhnnG+aNN/6JOgf90yK/H+5
	xzyAQMB7nB5kyGWrnb0XatKhltVQ7XWlGvKVLODJNuQSJ1DtbR3lYXQMZxLF
X-Gm-Gg: AZFdTZcnVFihY87r6sHtf0NnsFrTf8dMVvzHxZT7ys7tjahyHhdqR55L2Lxk83iPGew
	isDoKsugHxxU2sV2NjqiValrzgiFYuaNqCGW3KAtFoU/ESTg6sN/fHzTmzLQO+an47U6O3fyrBF
	Uwbu0QlACMCaSNSPCkEEZwjID1npeza56z/kExo3TYND5qW+g9u1qaUX0iYoUdMcoyywWNXjl0v
	e/Yi5Myy3Vb9CZyBg0uZ7TwoOCpMRv5SsptnD04kseOSJSCv7jvxIemaxkybN7JYCTfPP9LHrMb
	d2kYDK2ionz6KmpXHRkee4BYdqR7tg/jC3vOQ84Sfg5uP2WKnLSyQb+WoZ0e1Q2RpxV9NTcmQ6Q
	uIqtqdLvWajFIhDJpydJIj3TtCtcAd5Ya2GI7wQI337o5AwBWSQTHuVjUtCq5GNVHb/Tjm3w65V
	K+4D8hdvwavz1gq4yOt4o/ZvVocQP8E/CnqumaVI8PCOVyXA93VOJWI52qpe1Qg5gzMX4iyYav/
	O2jEnCbogwOhI1uvyK8ieecq3luvf03djqwB/UWiFrLSJNcsrmdvpyLt0P/4zmVp/ZWjcN9+m+L
	OvwrOIQXv0nEUEEHJNFZwDap8lL/ZB+k/MtITQ==
X-Received: by 2002:a05:6a00:3686:b0:8b1:e117:3978 with SMTP id d2e1a72fcca58-8c87b4efa61mr34328852b3a.18.1796023857596;
        Sun, 29 Nov 2026 23:30:57 -0800 (PST)
Received: from github.com ([52.148.0.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm4460314b3a.46.2026.11.29.23.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:30:57 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796019473.git.tanggeliang@kylinos.cn>
References: <cover.1796019473.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v12 0/7] mptcp: add MSG_ZEROCOPY support
Message-ID: <7c99024b-bd12-97ee-c9e3-376d50015f75@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 07:30:55 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Geliang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_regressions =E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: 1 failed test(s): regression:sched-baseline(3) =
=E2=9A=A0=EF=B8=8F  (15 new outliers to review) | Unstable: 1 failed =
test(s): validation:sched-loss =E2=9A=A0=EF=B8=8F  (21 new outliers to =
review) | Unstable: 3 failed test(s): regression:sched-bbr(3) =
regression:sched-serverlim(2) regression:sched-weak-secondary(3) =
=E2=9A=A0=EF=B8=8F  (4 improvements, 10 new outliers to review) | Success! =
=E2=9C=85 (7 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/46368645246

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/5c22958a8dcc
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1226343


If there are some issues, you =
can reproduce them using the same environment as
the one used by the CI =
thanks to a docker image, e.g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" -w "${PWD}" --privileged --rm -it \
        --pull always mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.=
com/multipath-tcp/mptcp-upstream-virtme-docker


Please note that despite =
all the efforts that have been already done to have a
stable tests suite when executed on a public CI like here, it is possible =
some
reported issues are not due to your modifications. Still, do not =
hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 Core)
