Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732825;
	b=43HvFCCQAF6mhMXwbepLywigmqja/+dxuI7pIW3rdwoRB3Qi3WS+jBhsfaliYGJAaK2d
	 XEEJady3CeiWJKWx4wdyunBlKzDwekKDkU/OXTWnmeuM3DHRXO2Yh5Qv4l+r2fz4Os8Vg
	 nIRefIpsAWyS8KSvpNoiyGW6ciwndSdbvF8657zu1gAYgNW3yaeSuC1SCnJ7GBVytrigF
	 +YEVJYMJ+RQEXfpIJ8Vvture7tpjlehOvwxINBVIade/+Z1TnhJ5FQ0PK4JoToXnVRk6j
	 dkCU8qHGDmp56XnXFqe44Wq+cnpq42W0rjZ4lnzEFOfTORb2VT8u2VP2D9tQ2cez7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=UVIsg4OyegMTTtT9bgA+443sAixHUfJt9SjmJtauCNU=;
	b=DiOpE4YGw0O7NdjpCzjn7W8va/025m3ulA9zzHahykWWkwAudMsnxqtJXd903S8D2Ae3
	 pn9pmS/TCDq0nePygxrkSs1C9JyX8tbFaS1+tSEw7g/XmyBeHPR1YGjWfgOP1CcoS34pT
	 9EL3Y2g87HjiwAsN2XDwrZkz7ARqDCTtG1W8LaUANwzLtpIpqfFAk31p/VXJncnYii/L3
	 lScdr90v/4nCUbnII9af4fuETsUb4e9ux0YaXz+rbZC5Past3PE7juwEJ7+xKEWEbjVvL
	 Ik9IpGwMalXdDhIh1cZdTQ+9c7weVMEdIg8zKN1gwp+VTuzHA7x0yl/JK6lhTj5ZIKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4asJNZR;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B3A606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 02:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4asJNZR
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56077e73778so1087331cf.2
        for <mptcp@lists.linux.dev>; Sat, 19 Dec 2026 18:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797732824; x=1798337624; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UVIsg4OyegMTTtT9bgA+443sAixHUfJt9SjmJtauCNU=;
        b=U4asJNZRG/iQz7l/g+pTKdvQx7IEJQkPQ4Sb2XFNpnh8V1E//Ge4VxKIeWmjrwuZop
         Uiy+/cd8o1heuhRxCvEaHHURrWbUMxb/bxl+PFDfTGJLMLwpgrb6dP4KDKXiS3WJt80P
         3GAJ3QTzf1tEXQMdUde0F3XZ1KisRqote8ypvfiVzS3ZwsZ1WtWaXrSCp1rUT0+cfC8p
         alVYz62Z2VFUvuIBIa7b34KNdoOmT5BmgS8GIZx8QDCLvNPtliEjNrzCeKgidenhTSOJ
         NEYBX7N/yrlcZABaYDn9oy4KeqQAWPrttg/JRXriSYxo/S+cOi5F//Sd8mPxZX2uBbFx
         +zyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732824; x=1798337624;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVIsg4OyegMTTtT9bgA+443sAixHUfJt9SjmJtauCNU=;
        b=rAP1SNbuGpTg87zX+b4uReWyV7kz/Xno6iwbFNWojrCzco+EDgJ9nkql7m9mLKw5/d
         l4KwVUzSj3IBg026HtkmzztCAV70LI3zGP8J2rTjWzQ/BYHp1SecraTqbaqnCCsM/h0R
         WJPUy69a/NB3aG9/MI/f+RABnFNZeUWBMqKHk7hJ1ix8y5yHGkN/z1caWgsnfT72FJEm
         8hdjfikSF1pQiSSum5W1vyZIiGUMTdpwBjBUuYaQIWUIDAZL+xhsOC2/aWiacBWoMz8B
         9XSIYnxQMBAAMPgSyINT1STNdPskuTEAhc74UkVDpaP2VHS/VdJ+43FFuSUxtYiCUjB0
         J3EQ==
X-Gm-Message-State: AB4q+uHgDj2MXe78xyHmeSrcQMNhJQ85hK1xpuupdyQYe03eIqb1BUhU
	A5ZlGKYRj+J7Em6eJ6JUI4LUKZ9bn8k2XKrWv7qKfbyEVy0LJ/4OmM1WmAps
X-Gm-Gg: AZFdTZdqy11wuJkv1T70zggHtkQPvV2B6qCrdns4KskHUDSf8KHo3tVQzKmQC8Az2S6
	BIkhDcYRDn4h8WOP+/nMYbYOYo4yaCPXLu1OvgL6syfAriKzHktdbGITOUr2Hr8XOACcNjzRROZ
	0dRqrD/qWsLvJgQxEKkbdEVfsGNYNziUY6/JeW3QvWBoA5Tka4LSJ8cCiffo/mlJcsVLmMCEv4h
	JtQihTSmI9gD8xxD/FgGHhVh+74aQkky0e1MsW1hXW3bcBizCjKwevXYN9Du7h8MUcKb5Uk9iv9
	21jgzxOLGxjlieMC2TveYKUScG1FGBIH8RihMGsq3STNRGmTEUP7aWK3PdxiSSDDmgLI8i9FpDP
	c1Twfq8NFBQVwSa0/mHBltY9N3g9Ob+BiUdJn9WYRD+X1/8VdHAHOc456u27rYX5FL3b+0pXwE7
	cgjb9d5EXqpGO6RbNbgK6HGQbxbfBAostDN4uSi0VQ9Qm11JxplreCALvyTpvKL8CvXfBY1yAWj
	RuhDDMivRLcf2NT06aeqYTCBsz8KMVxdeLJOXLb3mRBiyhxu9RY8j08Y77zmt65CvYOsqX2rb9E
	CKNUWpWb6qPn9l4jVm+TlQmmoXWDqA5kNeKBr9FSaPIQRVUIkcv1qZFddspf7hlc
X-Received: by 2002:ac8:5e4a:0:b0:55f:e4d8:5b1a with SMTP id d75a77b69052e-5606a518e99mr56589271cf.28.1797732823901;
        Sat, 19 Dec 2026 18:13:43 -0800 (PST)
Received: from github.com ([172.172.206.37])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247dfd3d7fsm12926056d6.2.2026.12.19.18.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:13:43 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
Subject: Re: [PATCH v17 0/6] mptcp: add MSG_ZEROCOPY support
Message-ID: <45da5e9a-56c7-4e53-93a7-b8c14386a062@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 02:13:42 +0000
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
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 2 failed =
test(s): packetdrill_regressions selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure regression:sched-baseline(4) =
regression:sched-loss regression:sched-rmem regression:sched-rr =
regression:sched-serverlim validation:sched-loss(2) =
validation:sched-weak-secondary =E2=9A=A0=EF=B8=8F  (1 improvements, 137 =
new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-=
next/actions/runs/50561650850

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/7b937f534f=
2f
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1249134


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
