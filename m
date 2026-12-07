Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633545;
	b=aCY3wSXxz+Xketbep3asjp/t/tleV5pmDbwj3fJUiamx3tqNvj6Jl1PvD6AqJ/C28qfy
	 gHgN1ansVctKBubty77khIp0ZnvYj57L0+Q0ed4g1gKnbCaq8zwydQIky6J6VJsvdwfsf
	 GPbGwHG0oTFXWgk9B/2R1h8IwjeCGW6vpn7688zdcBFXRwdd5IskOEHuyuZjNC+2zeBvF
	 CPrUZUkkEFyVTgBsgf5GOmPJv576yI75s8fAjnToiPn6D0O4InkrKPRJyPAmGvL+/36Do
	 /ZfskcsRshELc5+jQFegXED8oeacexSQOX/BCAkMEdeyYgQXneUBC/O5CrFIq35cHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=phSFvl2gd4jp11GZ6K3KGwbBAeCb/bchsk8bxnsFOgo=;
	b=ottUYma36S70R1V/dfgIqhC/WjQnLV0Q89a9v8p46E+Me4Bw4d+6y7kQSeGSrRUPeQqR
	 lkwwWIQAgZm2THsH9p8BJ5GGWkr24jgU6MTZx1coAQ9ujtQUr8ERKT2XEPBGOi+IMQqE4
	 7xxa7f1lFiUeSrjAD+DFZxWJXY3CibJ4s6PpNxvEApOwEovv3SJm52Y/4D7LruIDub54W
	 E0lcVJEHn2VtyLM+qBHFqX9XeTQ62y65cErS4ehree6E/1HTsIwqxOA+OrxnbHyRyK4Cv
	 X3OIxxxZwQO4WmYBpvLu2Kftb5z1phizRkNI6q5LUb1N/ygPWLmyFxZldlpFBlKGPCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXvHF32p;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCE6606A31D
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 08:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXvHF32p
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949b0d32315so235285085a.1
        for <mptcp@lists.linux.dev>; Mon, 07 Dec 2026 00:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633544; x=1797238344; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=phSFvl2gd4jp11GZ6K3KGwbBAeCb/bchsk8bxnsFOgo=;
        b=TXvHF32pzDI0AbGYVzXflDkLJTTIc4MJY4MGO+UQ1r1BmSSRbibWR6yMqmZJ1+1bGa
         WIgIVpfRl3YWgJ0UqgET8lGZg5Qo6lcb9uhsiJj79z2OuA5zsd9tarPPZ4F69+xy41aY
         Fnmlf5G/MhDciSSe4l8cqPSscR1rEIy3SJTKA/OvcKE4cRd6GGeZ1svepyuhTeS56x9H
         hrp875yx4XTC+z4xKlcuuYYSYo+9QqhJChrcmEqaZlA3fxkEt6J7Rzdz17YoQC+OqUx9
         JHEGUQ3VH0Bf/S/orqyI7d+hCT+looJmi+JF4w194SKRDo9i8I6gbbK47qvu142k5/wI
         bzzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633544; x=1797238344;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phSFvl2gd4jp11GZ6K3KGwbBAeCb/bchsk8bxnsFOgo=;
        b=jXSiSf7db59ZYpPx6eTEhOzjeDbXs8okxFcT6Gawiwy4q1w03BtcLbGtbf1biWH/1o
         giiZosGwcD3YKSVI+t0vXD5HcxV+2E9/5USlEUIeC4Ju1QAaqyXzJ5qzOdZUu5psdk7K
         34g8bPropKKXlY/vxxOVg7nRNZ60t64DYe0i/Z1w1VmGWY5bLCYHNMDy2KcWWfvjUbnj
         ERepYfBa9Q78lhMoWCbFjvrk8OA5TvaLn8vvuNg4zyTABZlKRjx9hF6MLY9iT2q0qBN1
         XLT9M5vHhfkifOBPLwIryerygSQykBPDL74t4tqxYN4dJDAmTxlTiC9hBTj0TGDl1bpB
         RTuw==
X-Gm-Message-State: APuU4Z8cvDbjuqwX0u8tFk2qZZLXo04VwNNe3lZZw0Q71vw8MRCeJyTG
	0S6GjaD7axiWyFNouvSCQAWpfwSdw1Keof9KBGNbcBDaVjuxom+AH9U=
X-Gm-Gg: AZFdTZfSb5sJ/9Zl4Qq/BAfPoNRQDNSUE4OmOg/wYorWXHyW/DMhyorsPSicYM284nM
	CtT7Ew7ywex0Ex0KzbS6a66KaqRsDTOkLdb+UfAssGII6nMzKOhVpnTeDktHxHUOA8g+XWb9XLP
	e3MZjsQx/hejqoRoOqR2kGwOawPb62BzY/g48WN7MP/hTHjWS4QvTMNGw2Mf0obOVKil4tynCA5
	5LGjZRJhz0achqHVk5Km7abCrfV/xYVP5SwuEYosl9+CYgUs2j/WDvSbDBxWE3MAhO99Pi9VXrz
	8igvUa/0Rsj83xenVlrLwon+WT0ANre63LyjEjpDiKYfWFFBOWiz9+Yt1jI6IwSkT6TjFpbl/RN
	UC1FMQcJKWNf//+iAm9sEV6Q+N9bgAiCByTuCDQitt856d3gSJJe2WAX/0QOo1+HJaWIo1WJwRe
	8/n+gs2DyyhUzc87ZMWRmbnedbrVavA981bWz2eNGhNU3Eaao58rsxrorNC8LDmyfQORTGXCATx
	y4YWur+fq7uFWWdmf8AflZcibRI8QoU0IAvK8oalEMcFIhLYa5LZ93sisau35l/8fR3ZYXa2suB
	bfuTuRn62bDOwN8WZlIamj3K646viOK7cW4NUyvSpLV1sR4cnsazQG0jsdfOIy67YA==
X-Received: by 2002:a05:620a:1720:b0:93f:1936:b229 with SMTP id af79cd13be357-94a82e1520cmr1600863485a.77.1796633543743;
        Mon, 07 Dec 2026 00:52:23 -0800 (PST)
Received: from github.com ([48.217.251.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4ec81asm880748985a.29.2026.12.07.00.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:52:23 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796629227.git.geliang@kernel.org>
References: <cover.1796629227.git.geliang@kernel.org>
Subject: Re: [PATCH mptcp-next v31 0/6] Reduce the differences between TCP
 and MPTCP for TLS usage
Message-ID: <74f52003-ed1a-2037-d4e6-aa1e27115803@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:52:22 +0000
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

Hi Paolo,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(4) validation:sched-loss =
=E2=9A=A0=EF=B8=8F  (1 improvements, 63 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/477774=
70254

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/456493d2a133
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1234007


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
