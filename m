Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813611;
	b=zGypqXFlfQpzwX7nLyUvvZuhRXz4Dr7Fcf/zEK0F0b3dUX129ASbBEX8FBZBu5VfSPg8
	 Oo2l8R7s/WIoCJSLFWO+jVW8/J2rHMfHKVGYiz+xuJxupNqUwWl60MOi7n1t49CzbVmV9
	 E7C/OADKIcFnUxWEfvUxHaHz/5DfyNdFAqKqfrw3WUY80mfLF8L1R3fLYXaDfnYMwdmRv
	 BHqKHDx8K4yb4TSkEq9yQzztNIXprWGkJKED0uI7Hg79SRpN2zg6wYGfNw9ULWc5C5Nfr
	 WvxcG9nd5YIezZRWiI1mV0WzePQ34xZN69UjbW8ZMRIXYvDXJDwDN7L1OGkvyJPRkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=7dpsi8iHnNtaq3l+DTbUe/gTuni/eTJY6y4BQTVQpmw=;
	b=Rc+1K4rA55lAdfhF1fenNpOOZJBGkmp69/rA/M6p8QgnutfZ5y/Mp21Jhe71kvtf3Ccr
	 0spXbnaF450amIenlK1YWRaC4SazN5EePlsqRRhk+ATI7SEDkZ1a/Ryhsn67i/Kz/yd3b
	 SymZLBeaBcwrpq//O8utNb4w7fv4yCuyeReh6XMIVPA/0+skIsVanYDdFdz3O+lnZ3xNy
	 ZpOC8vtMBxPjJrartOpj27JYPXNPxldHL/rsbIZCTuojcHHk5EkkyvhCShH1+NQnp+EqV
	 Mk893LLt3rne4gfhEgfIbW88ckrYBqW+zhvQtAi5l9nsMrhkXd2ghDjgDIR35+ynynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBHaSxNZ;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D6E606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBHaSxNZ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94965745d92so89517485a.2
        for <mptcp@lists.linux.dev>; Wed, 09 Dec 2026 02:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813610; x=1797418410; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7dpsi8iHnNtaq3l+DTbUe/gTuni/eTJY6y4BQTVQpmw=;
        b=aBHaSxNZQ30EDvVeeovk8flFYhslGyMbspbaWK55KrMl0qa+KEJzdo2RU5tVltpb75
         WcVKSoBJT62IthUVlcJtZ4ednjCXyxSqxKqqtTRTAArsnvAOixoepN7ADnGV9wWFFfTM
         4GUToCk97PbJHTlw4sGgiTHG9EGOx87cs01LM8QFM4lP5SpkoMAPwXWBO/IUi+6sYoWp
         uEEL6dDNlC8UMVa+9EFmHyr0WmKz8v0iwsMmmLt1jvCX0YSYM9jYKc6PdNjWOc1sCN0e
         BdKBKGRsOXySLGlcUeH+5lpaMI2Na43Ssyh03PRQt9lLY+RZk1IA8w4XraAVRZLE1gmZ
         kW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813610; x=1797418410;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7dpsi8iHnNtaq3l+DTbUe/gTuni/eTJY6y4BQTVQpmw=;
        b=mjMLeF+dr9h+Ebmb7rTY9dvYiJBoTqJSQ77D8bGgbo4VKk84nXYEIQ8K2tgUisaQ1F
         2E2IqOmGKVGJdJ/wRcSJONPMafRAir4rMSjkrvmyBYY6mFWTRC2XYC6a9jQmzENKDc0e
         IemTewWcBfH4Ij9IluZUicnfVGOL4ZEEex1oGwC7uMLoUr19l9nELz0+QUYs/Dtcsw63
         Dk1Gt1MBcJUlGW6vWIMrRMFtgalYj5/i3l83NRdFr4SVzXp7G1q4bcWOyGrn7ovuoBLW
         xRkqtpP10aURsGQrwne7iFieCZp24VqaccpEpLury4tVFLcItgxV2B/2/adiyXDI7Iq3
         HISA==
X-Gm-Message-State: APuU4Z+60B7x6H5q6Jefzpt/vrSn8SDYE/6kyBPxn/L1pGeWonuIozrN
	+j1JCsYh9oaRXQCVDO23VY/ToV0G2WFw6nJePXvHyFJ5ofDNVFFADS0Pl79v
X-Gm-Gg: AZFdTZe3tIuqkI1OHlYlnZu5Ji+C1jj3Y9U7vkzBKgxzaxJUQVo0RzS+bSP0RksizD2
	SWkRRIE4jtflKqsSX+AE4pNljYsGiNI7j6YheXBw++jWjqSpEy6BxWXC+VV1n53IyPMaCKJKjdJ
	gwDBL0Ilx99+PacdRc88hchg9E72Gq741yEQCqwIGLF5u69eFkb9RW/5Ac+wWXIAYAT4r90xmqV
	7rTg8UqwZiJGq9owL3GcHkpB0AuXsyI6c0MQK20l4zbUJjCCftcnTYM8evyEixMIsUIrCZnVqZD
	JkudwguvVVPddolU+Ji3ZZoOtxJDzoQTFSopBf1dUxzLsvJqAxwnjQ6WXg3aKlxcuHm30JKWa/E
	YG7F/xy06vq05NLrvTpaRIjSPl0y2KFxNxN3Ut1HM7q8cg/gAQmpR676TIe7nhzpx4IWodcgKBm
	RkIIcldmneP58h56JyLghj7ji++o2SMDSbhAvKF0XPiHG4Vpjgof4gZau4lmrdVURWt7c+VIR7j
	Y9gNk+p6T71IjgvS04tqix9bomQKMSaxbJumZ/E3NuXU2OxCVmI4OPZum5BekgyKflXgrfC6KcD
	coBtQZ6gqet1zuPwxl3CCYRaVZ3DL5qJYa6T7LLYnYHY
X-Received: by 2002:a05:620a:46a1:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94ac2f589acmr377771485a.20.1796813609805;
        Wed, 09 Dec 2026 02:53:29 -0800 (PST)
Received: from github.com ([172.200.165.184])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac441f01bsm150111485a.16.2026.12.09.02.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:53:29 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <geliang@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v14 00/11] mptcp: add MSG_ZEROCOPY support
Message-ID: <9a1c5dd4-654d-31c7-3e68-4a6c10eded86@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Dec 2026 10:53:28 +0000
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
- Perf: Unstable: regression:sched-bidir(2) regression:sched-loss(5) =
regression:sched-mem-pressure regression:sched-rr(3) =
regression:sched-serverlim validation:sched-loss =E2=9A=A0=EF=B8=8F  (2 =
improvements, 86 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/48275545061

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/f3d8dfabd0b0
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1236768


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
