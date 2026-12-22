Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937634;
	b=HrHIautUB714F2+/+umxCs3R7eG6NxcGJfB7UGQa0EEfJZH0Dw0VkrTKIMoUYFadOW/r
	 3Zw/Ll9b9Tc6I7V3DrmtPWvT4736NVxbpMgLxNDqjt0xhq5AgjYspxzhI7DS3LszDj+6S
	 XRrEIQJVsIYPUpxzmuKzhzu6QQKSdz+SoMDR9US2Ia/ccjgDghRW4CbAftaG0s+KoNIkl
	 xmi2lGIQPP/3mWwIeppn9ye+dYNtaBtio0Hv5emWYKMaly3+/kbr3HLopn3fUbhHmx+S+
	 gShuuCSfi7/bSFt3UzhQb5o35on5CcaI8uZaS4USEdob/Vw9L6VfhTL5HIN710Xmp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=Zs8CqLb+RFtairQxsHRkbZv8DmpzcOF1eL+p2VJZkVA=;
	b=UurW9OyFhSuH7Aiexp9OXocbIAqPP/hA07ZTRqBhnNTDDz6tKI2s1PTQlVscK8imM6XQ
	 /kfempIV3e3CVx9I/ZTAXgSejrEWyShKG8IIO0wJ708I/H8rjikERJjtp3uH/5JW3ZNp1
	 nKjVDlewpfSWMSCVhqXn0EyRekQLqP1WCLERuSn/m43v7Fg6ErDmEtm5kvwjQvpHetLPE
	 DpDspPAx/Aqrcf2+gwLUTLdNpZyWjutjS0rqldoIb6XEbrxt6KuZz9KoTPj/6yLLs+L6u
	 P+gWJiLa6UNq7KmaXjmKQyc+OSHfMPuJRm/fo3E3GA8iiDpSLhrM6ZoUdi/90pgKhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+XJ95T0;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C17B606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 11:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C17B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+XJ95T0
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b2382bf051so404907b3a.3
        for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 03:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937633; x=1798542433; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zs8CqLb+RFtairQxsHRkbZv8DmpzcOF1eL+p2VJZkVA=;
        b=H+XJ95T0bYgdOiNimLY59fIt4HN0xnH5Pke20IFHCnqpKacmnRT5a9QX4BI1Lb+1MO
         dsR+U1HgKun0cV3ECtoSOOyH9oPwNy2zeTmk75ezWp0O81qIb9euCDqUVhozWJ+tkiMV
         a0GujewzrO5gqkyp4qUMg7xBBLF8fwUGvEhm3Pw5Yeb+fa4P4Tyy+Mxl5BxfOkwwSo5v
         Wj9BriDHbrDbHq93rzFzMr0PQmm2K5NSYw8DfV4Oi+PXi2LqIwO14z+wtuheCu90P60z
         +3to1p+AxNJTqHXexPFO6gacdzgHZtHQPT/oAyo/xSj9GtuPakcg4zR9nnkBJNsaBrQL
         1yBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937633; x=1798542433;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zs8CqLb+RFtairQxsHRkbZv8DmpzcOF1eL+p2VJZkVA=;
        b=JbSm2cQ/zU3V6D4VhqzODCR3cHQzNL9N0yYMfwGNPpquUSsyzxJEysg+HeBDAideZd
         u9+jAWZqgLWjHudaMYrpUTUp/Ch5FbdHDpAO/IrNYdGeIEwpYm1efEonLX9uj7rtvomW
         7SVOnxxY/SooEVXIbfr8WRDZL+WGVSWqaMneo5C96smxmnEwKy+JK3fOR7OBXzyJoWrU
         LAqtf0Tl4Zjd6T1ySv4L273KLBsZ4gXYzWPLdnE+H6ZvzJTr+RRZKNAykoBbJbzWcS62
         GZ3tJiKd7xHrPfCB1feiMFBw57OvyExvAI+dMb2FQd1S72PVkg7b5/XINb7ATnKU8ISw
         ZBJw==
X-Gm-Message-State: AB4q+uERyuEmWulfZGMByQxmp2W6MQEmLmZnOc2NkGvY2xXJsbKvGDYr
	swQ+Bugn/U3Lmp6n1r2Jntk16HHgFN8WOIcbVgwFNzKOyoniyMl7qy0=
X-Gm-Gg: AZFdTZf1PGk7XbkGLN0Pgo0cnPFgAsku1rFKQFzF25ytQOOZfKvF9qgMVAbrIeBe7wM
	K9nqphZu29IstvBurQXWC10J7CgVmQ+GCgt/BY84M21ceocLuHUyjuJ6sbTCy5cR6FjkmTYDP+4
	3AV82e9aaYAtrnY8EUxUPcZK/HPZ1X/J0t0m1ROeuEgAoG+wmJtNeI/9EChyarlGvvMDw9QkAQS
	RH5CRaNbqx4u7zZkR0QNNOabQNTgwmQ+uVbMue46dSHZ1oWCAgxhCMweTE/gahn/K/e0vQ6lLhF
	j5ICPVRA6wfjiM66bDWEQihVSeUtVnMqlIM5BubH7qK183t79o6uzbCFlMGR2IVGITV9jSFD5Z9
	yfjLppSgFltgsDn1ERFUOkF4Z6ugBeunOnf9z8Trm42h+3PGLn/bbmRvKlGdlImvYd9kxJhND14
	zOyRmF+1HXjbsXb6mb6z3J3WJ5ls9htWslIl2eSBbIz4Y12UQF2XrD5ISbxrLFBvjEDnIEmZRvf
	d7uF8DpnODACyr9ZhEWgaEEPrL4kS9opet0tN54DexGtOqu9hARW4CxPaBeIQC6RWwtkXdrf+eS
	jlVJjix99rtXg9kTod4PLe12q/ZryDzSc5DD8FHqvgx3RRA80JaLBvPCLXRP9dIVhejZONViIad
	xeesR4P0pKPY=
X-Received: by 2002:a17:90a:e70f:b0:3bb:6ba7:7c77 with SMTP id 98e67ed59e1d1-3bbbaed31d9mr1557350a91.6.1797937633264;
        Tue, 22 Dec 2026 03:07:13 -0800 (PST)
Received: from github.com ([172.184.211.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm17136106a91.7.2026.12.22.03.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:07:12 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <geliang@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1797932095.git.geliang@kernel.org>
References: <cover.1797932095.git.geliang@kernel.org>
Subject: Re: [PATCH mptcp-next v19 0/7] mptcp: add MSG_ZEROCOPY support
Message-ID: <9593b399-d375-a6b8-17c3-64aa329b8531@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 11:07:12 +0000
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
- Perf: Unstable: regression:sched-baseline(4) regression:sched-bbr(5) =
regression:sched-cpu-preempt(2) regression:sched-loss(5) =
regression:sched-rr regression:sched-serverlim(2) validation:sched-baseline=
 =E2=9A=A0=EF=B8=8F  (5 improvements, 113 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/510294=
44950

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/c78b6ac86fcf
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1251136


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
