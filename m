Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572372;
	b=YJuriA1PWpmTkR85/Cuo1SpcYQ7WUyHxfbgcCkXK7lNvSD1kaYXu+mMwHeYQhQEcwehW
	 YY4vlzuMbFLHrkWsTU4Kf7+FNK0C60Wja/++SXC/9fkxrqtrHjrcxuu2PhpE/tZYVMkns
	 m+hu7CeeIL6hoNX1IzQL4J4DDZPRAfco/JVz3a8mTSXpMs7ZcI/nHwdP/pQgcSAQiPEHC
	 Q5axPxfxo7whTqp+oIEsDrh36cI9tNBTmYTKUldxdHJNQ9URE4KnYue8UDXwxA2d7QWHe
	 DSW7U7BsO55sKlb0unAT/GdCy7iK/A3W7P0TWSMqXOQ89QlncIjW1AS5Zzu9JZ9DzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=cUb2pbuYO9xlZrozM/QIHM9D+igv4/kZ/s/Gv9htORE=;
	b=A5eSDjjCMK2v7PJbQj3ONDcYU+jcdkc4u8ih5tsH2Ip1NLW6uFYc0H6LJrbNKWn02WMX
	 lBoBgD2gHif6355PzOhwf+CJhxJEHId8lECLG8o85DdgMO6gCD6qI5zmU0HhRq5xrp4i5
	 8AXMbiIbbMHaoWMmhG4Vs3VFFgRiigUdpuqshCmnyw7fiIuMbiYMOJUjIVFfu08aZVJ/8
	 owb8p9fLYXGKWS8t6Ok7qu6DUhPwtKjjweUJY0HLy/rKggmRZPfmmUb+65E3ogJk7MdZ5
	 mXysZ/Zs0SPJBce+9/aQgExdG5BFSuWFK5shBiiuCLIG6jWbN15tFgs5gDmcEjjQC1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRygkN7H;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4724606A32C
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 05:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4724606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRygkN7H
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70b875f6f13so1191213eaf.0
        for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 21:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572371; x=1798177171; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cUb2pbuYO9xlZrozM/QIHM9D+igv4/kZ/s/Gv9htORE=;
        b=eRygkN7HdSZSV0gg/nG7xTppjqj7+rmrS2DuB5v+qAOqH+KvIN2T9w+wUsCYqxeS6u
         Nk583Hv1rxJBScBCfafCWFQPpuDqnhODz3bgYx7yERRilgzqvOnbNm6FKzrLgzLdc7EF
         jWNtontlGSCIQTbLGytsdemKYfjkkKZiabMbfRUE08++9bGEznWjU7RC/kUgWQkWWTab
         oeOS2TJVXNO2KTgD9fiAJaoe72C5HyEMwKtA8oIAbz+vdRL1V5HNpWutef+J5du63YHg
         KDtGGGmZFoqUQOZmIrps8VS7hwbrNyeMXlopsmmbomLsegdacfzx6bb5mMDAb/HhdwCJ
         MGVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572371; x=1798177171;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cUb2pbuYO9xlZrozM/QIHM9D+igv4/kZ/s/Gv9htORE=;
        b=AIObQ1WPbfxzpIswvVdEQ8kRKyLDW7Fu8b6Cwvce6UKi/vRE2SJriQXZHDx0EfumQ+
         68g3cRNBIWXzBJc/5V48GwEO6k/ztNHlfR1gPLrVeje8unGIzq5kZBNYETPOCXbUlyym
         ans7B2QxKtuscS7MpraqQVHZ3W40yh0eJW/Ji7uu9hj7XorbYjQqpo9RAhW5rLKe4i7o
         ErW/yYN/Mx2uIzI0WoQDum2QitpOJTThTgPp3oqzCZFmkUtH0QE31Eu1yLosjEs/UlZU
         hiychl1NsM5i5o9QjQw+IYhPoO6GZkN7SegQEK7ofF9iO7ba15S0CPWpQo5TYVUws18B
         U0gA==
X-Gm-Message-State: AB4q+uG25szqWQGBPBRoyJ4LBTjEptrQo3BwbU841nmchbqhHJbleYoZ
	KYKWALYjwrj2QP0ASGko5CyPRJV46PSdMOwhRi+y7P9CShTmYCJUHG+cq/qNsps=
X-Gm-Gg: AZFdTZe4CAefWckeWvIcw6ldf7QcG3o9lLPGw43C6+Oq/MyPjy3zLHxOHEgyMNXV8VU
	cUsle8HEOvzjXFn6m4QShg7xBK4JXfs5zkG4T4GRpK5LJw+476442rq5Fnr3iXzrQwOPgCBXJVv
	Zq1U+MyTueFz5DF8qZbxPfKGgLeiwQPVbm2sBb1vH/U09KwZMblej3CYom1xv6AeyNxLBhUA+S1
	aKdIKheuob5cqvecFjpqHoa3AtKEpJ1fcJk93kcDXRj77ZJKuUzamqB6RWfStngz6R2VnZgUscB
	GIlyabpXy+9PbLA8HPlw6QZbDI6UYiflQgEr3XoCP6cW506jTDjS/82ePkfQbMyiyYOTOapzkF9
	VtYRhdQp7A4SlpUPbg7aetAji8O8/tOigM5JbCcwJFgSj91rl35l4H+Lop5+dx65it4ThiFsXyL
	L+QFCI1WhdqNt2tBXozSbSYKQdVfQf5Z2ngc7hBoM8zXIV7sb6/ezlJaZTfk+CIVNMwWKFT9afu
	XsTnxRVbnc5O9y7Xy7+9zTqhndprQnCCCAOG6+H2rIN4hPG8PliVlRpNeJthhxipRYRKXW9hS2D
	J8qK6/hETTrH5p6d/Yg82VOiefAz4asTG18kbAYaiPw16loEn7bNR6ODZIM3Or4=
X-Received: by 2002:a05:6820:2910:b0:6f8:22d8:6549 with SMTP id 006d021491bc7-72a21c4fabcmr772847eaf.9.1797572370702;
        Thu, 17 Dec 2026 21:39:30 -0800 (PST)
Received: from github.com ([20.59.237.136])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa271841sm10140759eaf.4.2026.12.17.21.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:39:29 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Gang Yan <yangang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261218043516.56272-1-gang.yan@linux.dev>
References: <20261218043516.56272-1-gang.yan@linux.dev>
Subject: Re: [PATCH mptcp-next] mailmap: add entry for Gang Yan
Message-ID: <6fd122a9-a042-dc23-7974-959082350f3b@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 18 Dec 2026 05:39:28 +0000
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

Hi Gang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-mem-pressure regression:sched-serverlim(=
2) regression:sched-weak-secondary validation:sched-loss =E2=9A=A0=EF=B8=8F=
  (5 improvements, 75 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/50228587484

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/f0ba5cd9ee5b
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1247484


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
