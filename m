Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955190;
	b=CxpJW+ZUnBtK/UtEFVpRYcc+b022VmCSb2rfZaA96xgWXBUZDOUodyZoQIwFAeErGFax
	 zMccztR33PDjzZaj19al/VmJNnKHU0BNpcNCKC8B3incfq9X/VVP5vFNltbtQwuXNGhzF
	 jXfRMTxa/BngYChFpzmlp6HSzoIyaB+HlL3C6lGqpTdydCb82TS4fhvS9fCaZPDwLiDh+
	 UP82k0VcRvOlKSD4wCd5L/3zBlALC8WfHhkemH3GXHulPteSr6BFggeLVODdSwt6sqgNt
	 LOZFjihcdzRBBkNTTvWYNxpZAmaVTQNFwSpxBaeMDwJ+kW4Mji0uazfqGubE5KjuHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=M/nGWXPGVS3cWe8Ss39I0/TFcwoL0zg39gH2PwMc+Wk=;
	b=CZpFd9CfSP/NCvU9phkg8ZAJKJ9jTQMj+/KHwv94sKjjy/sEDgdOiAMuQbWjHcd/ADJL
	 GNYXDHy2tiFBiyv+bUrCpEiK5XsiRvfqN6Nb7z1bWufREkpkvTl9ezD7lWpgNZZ41Pqwv
	 hgsnNj7XtJUbbzcClGogHfW8k/Qs0oQkvWiZBafLX5yFBaHgr53NML6DdBDGwSHsqZFx9
	 XckyEFetxr+edIvXUD4+CZrpgs+NwVB6A4WsiVtflcAKVN3WldNkznDoyLMqTNhASPhYx
	 oE746GZ0jmloopvnnlTdSIoBJ012liu9SpEUN118NPqg+VJtGW7RXpLxOE6jOXS8jtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+bKDiPk;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12AF606A31C
	for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 12:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+bKDiPk
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso3505362fac.2
        for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 04:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795955189; x=1796559989; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M/nGWXPGVS3cWe8Ss39I0/TFcwoL0zg39gH2PwMc+Wk=;
        b=M+bKDiPk4go7VxNaexNCrW/UpDyCdOBbWnlnRR6w98ZS3t+tbPacYgDvIi8MuDFDQ3
         Kd9eLwAnqv1JogTFX8yl7U5FwlNo7+393k7EV2pQm+cSGMIiOoe8EQpwNtsv2pKlHdRz
         DejqIXJAtsYdJVNs1ukV9y9bqo4uLlJEPNS3YAviolLzUzuj78QyUfmVhlrK6B7E+m74
         vWJrlAJcMs69vhW9fmG/FyBspZ2GFjmQaQFlsyz2I91QgBzJ85daVr5l5mCv+0s08DN7
         6spXcy4psB6G1oQBsw59Q014A02nR64xx3//pphL3fg8WTHlS8t/OQUsOJYSAD9EKv+5
         fi8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955189; x=1796559989;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/nGWXPGVS3cWe8Ss39I0/TFcwoL0zg39gH2PwMc+Wk=;
        b=t1qRT7ySjKHr2sJKRm1iJ1eeNJPFLHyjFlmTI9jwqQ/jMJk9o8karTXVx2AteS3Ccz
         xky1g423bN58jvHYufOS3PW8fCGexCLBNzFZ2n2+rCk3018uJAjbCxAAEE49vLKl/KKM
         Uvs6CET3ohXubZCW1qT8hKyP9Y20BQTA+RuWFiQbWDCrwLvvB6/6l2LqRbVXmYhsjviw
         exBRE9BnIuHZFvRwH39c1cyPPA8b8AailXxoF7ty6G7nmh8t4yHBDzmTvDA+zqHuxtG1
         pS5PKMgtbn/jHOe9C6z3ABFZeKvV7pk7Sbj4iJf7zjcUaXKeZJTGubVKkV83hUFa/Osr
         6BtQ==
X-Gm-Message-State: APuU4Z/IpepWFiB+It2qJ7AHfLFjgL5gvo5pt+jYAHUVSKIB2cMfpNWG
	oDdy2I2/0JaCPFtdhwaXjbId4+7N38o/LM7R+EJE2xWQZZ+4R1VKQbQ=
X-Gm-Gg: AZFdTZcRWAl2LVwrdPJdDPV66GtJKduLrZLPEP5Ms6I02yDS4CCPkQ1/e9lS9gmj0Li
	E+enQKaCgS93vQo4YUdexDN+j1PMva0felgjM6rylxKR7GHCMTNch6ZFoCDKnOeBzNu6oBtmI3F
	WJEgDo/ApK1EosAYkJAX/6SpNTvNzXKjJnTgW75iS8R4m8h+AHvLYIQUq7of1IC03r3K5nMugLu
	AY9IIVoC52mIt29PdStwYQ7I7jj8eCWyf5bbXGt9aZGvTJxPiAjVrKwuWH7xP8xdHD3Qt6VmwI1
	hyzR8KVyLsUeHlDe8zKBKDIKMIQ+maYdC03VLKwAfptQOt4dLtXKFFr89D3CjWnURM829JbjyHb
	3c1c9x5VVlSprfFi7HeioVyoFE/IGHPAzGi5LYXyNXP0PdCqBFHn8uIYTL8FASzM8wEkH1RruaV
	fC2sDWy0+OtpEKKSYxv1cjEBzygItReGhhs/KvZXXMq+HNaay7UlbDC21Wb50AiHhipYzSQcneL
	A971bDFwpNR2rqQb7wmXDkC9gdCdPvaPv9sP3nYN2Clpdv76TglaOKN/qJPmzK3ml6umCW882kb
	SxUjZ1LQkaLHVNDM3KdTXCQ35g3Lao/+8wivRuPf
X-Received: by 2002:a05:6870:46a5:b0:49d:c3f6:4191 with SMTP id 586e51a60fabf-4bc83b5bb0amr28797413fac.18.1795955188699;
        Sun, 29 Nov 2026 04:26:28 -0800 (PST)
Received: from github.com ([20.12.247.63])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm25147848fac.8.2026.11.29.04.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:26:28 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Lin Lei <llleigoing@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261129085228.2007714-1-llleigoing@gmail.com>
References: <20261129085228.2007714-1-llleigoing@gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: avoid underflow when growing subflow
 rcvbuf
Message-ID: <3e31755e-1851-00e5-a009-9a6f28fb7f5c@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:26:26 +0000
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

Hi Lin,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: 1 failed test(s): regression:sched-bbr(5) =
=E2=9A=A0=EF=B8=8F  (15 new outliers to review) | Unstable: 2 failed =
test(s): validation:sched-loss validation:sched-weak-secondary =
=E2=9A=A0=EF=B8=8F  (21 new outliers to review) | Unstable: 3 failed =
test(s): regression:sched-clientlim(4) regression:sched-weak-secondary(3) =
validation:sched-mem-pressure =E2=9A=A0=EF=B8=8F  (10 new outliers to =
review) | Success! =E2=9C=85 (7 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/462461=
36723

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/59062350a34a
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1225603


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
