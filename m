Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523913;
	b=dtzcv1QfzQ5Kj6kqSP81G6h7+8UbRNkg2/Y2pX3JMinlMvf07+NogLFjQisG1Fy8jCl5
	 3hGFeOxjImbQLIvpx7EdxAh1c17uAwtV0X140Q2cn8kmf3CV9SvHcQGwybo6IKg4nPXD0
	 spgcRRL4J7mci25y6xa7FiNgCkQV0h9Nt38h2QNoBIz5KYmVYQhbaU0D14zIk8QYJv/Ma
	 oUKModl6Ukou9stC6+tytogQTTfM23xc//eFlVAX970XjbFKugrAnH4gbtq3CNf8fofns
	 tLYOFlOM7snDYYqqG18CMqt78l6A0SJ6uZ4knElEaJy55iujRaiLigqt4PgI6GToKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=1TEqH1RrsClUogsE9fCpD7dJ8zfq624E8T497UFOLjI=;
	b=aMDWhLfpI+/SDF7ki9wzdLqy1l5CZo/86qANuPqKE2AOF0bYt7qeAHNGsHcuOA3bGGmw
	 tMdNXbhsZN+e6NFrFfm+IJaF+6x9F8m2TrYUWa5q0Udqr69xVA2fB2aPY/Srky9iJ1cv9
	 9VX2GFRCSxat5+ymtT6//wsjutIxfaQknoohzwPVPVEDVa+Jl4WIio4UUoIyRoszlrDzU
	 YWRzgH4QORI6Uv4qz8wGx5CVjCDWGxL9hLQzIwAy1iOoFC8ZicQUJtPsBmXBwxjgsf4QP
	 Nj2ajX79NhTI5iyQBDNTJN1gfQUEv1UKsN/xLEwVBdWmqpTvHEz7af0nhqFDeeSs66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXEwrBUe;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E66F606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 02:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E66F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXEwrBUe
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-703be215729so919326eaf.1
        for <mptcp@lists.linux.dev>; Sat, 05 Dec 2026 18:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523911; x=1797128711; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1TEqH1RrsClUogsE9fCpD7dJ8zfq624E8T497UFOLjI=;
        b=PXEwrBUesWxz7FbWuZNjrwcYGTlXr29cnTQao3uAaqPvwRm5wub1OuC82SNHth0AED
         XVCDRjFwkNR/lP7hV1On3Ewwcs4Ig2NihrLLKS2fwfwidQqwxq1PJyF8iUJzrL/6tAkI
         G2N62RN6tpbh0OAc5KM4DXoFAofvob3v8M/C4HxpQJ1wMoid4HDzWQRkF0NdUj8rmMYc
         qdbH4nXTpMaLMF9iFdLHUS0khLTiPBxEpejduNr0B/xqyX8F2Zb/FpacRfAqWJNWBKn9
         iPSkmeuaY9sWqJ9p3iTypC3dZcH2cJ/c80FRqLck0YlR1VO44/yOK09hQAIirKMp1l+o
         dgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523911; x=1797128711;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TEqH1RrsClUogsE9fCpD7dJ8zfq624E8T497UFOLjI=;
        b=rUIAdsFKXJM0/8Z0OLtlZHfC/oXS2ueHMGEVTLgOQnpDIRvnegwa8GEQEn5cqlsrIs
         qTa+LSOARJ5GsQFPBX86Sq9r9m16yhTy+iOR4Au3bu+dPbQymSNk0U4TYLTh/PjiEh1M
         5qokH9nPQHamAZpspl2VCgfUifVhWP01anFG8svUtgRGpm/2ULxNWKQ11R8kqZsPpbsn
         TGjSlxcy1Ir0qplw4O1wviPBWnuWmH53Oa8xKlQDOdL+fLErVDakV71Hn7n+o+VYhQX8
         99RMszFHIwwggr5z4c4BjqPbkz/RBX3kwKWex0Ex4wShnnqw9vBqcjB6BScL1vtao+Ms
         YGRw==
X-Gm-Message-State: APuU4Z8e5aXb0hVuLMKHQJQtMm4furfpOdvmj2TM32WGWJ6yxGg6w/zr
	5QOMjVbCHxT3KZACVAIr6NgPr5DeVcq86mFhQCMsdgf3zFDttgBUnPEduz5E958=
X-Gm-Gg: AZFdTZdwJIeYL5ErRd71Mtpq4tyhtkl8vhwjKsPa1ifuy/d8tRBiElnrtiyAU3dXmUi
	1XbvJfpSIsGkxFNNFVVHLzmWhbX3FQLBV8az/B4GvjcqjFXY114Qf8IOICHjIDo2jDuIy7yGMuz
	iZYfUCk8BkxzMBDGIF/uhbUEv7wdsrOZXVVPYoaPjZ7TeY2oNFPlKBcWRWQye6+jVXFRAtVP0GK
	C0JpKyuVQGqhw8wbIuHxkahWiHW8eczJDzCgnSejwpRnh/DwWPyisdWcocuEkIxH4N9vkGmReAd
	azCE9nFHwC7GgRltUe3fSRvrrJ5Ig+Q6nejSHy+TlxkMKoGHhFQZU9vQE4mY8kI4RrpmWD2ZqH6
	HCt3qG9PVTt4dJx2Go+PThRie6FLd4Zg/cESM/3Msc0fh6Wgq115AhK20sEIKCj3KlthdtpZ82Y
	dwDYMHSzC1xoaQLh8G82u55Vb/y6b7S19zzakat7BwObduAEa/X4HUWGrttBdGk+4j4D8XpGmlT
	qzeFRsIqxR9apdMDR+zkqRX3l9TMD4NMWRAU/vfxO//Nq8sVZ1UUqaaAtMs0IzkC0rEVrusFRzI
	XCK+NN1Jj8L3VdOx9j/WVqLKPRNAbFF6B+6+Qo5Ekw==
X-Received: by 2002:a05:6820:55d5:10b0:6c0:7620:fccf with SMTP id 006d021491bc7-71bf2073683mr4190316eaf.57.1796523911342;
        Sat, 05 Dec 2026 18:25:11 -0800 (PST)
Received: from github.com ([20.84.157.244])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6659446a34.22.2026.12.05.18.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:25:10 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <30e3f1d6eabedf2cc62dbb742d48983187c90ffd.1796518897.git.tanggeliang@kylinos.cn>
References:
 <30e3f1d6eabedf2cc62dbb742d48983187c90ffd.1796518897.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v9] mptcp: count the DATA_FIN in
 mptcp_inq_hint
Message-ID: <f6ce1389-f44d-b232-1ab0-ef27b13433a8@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 02:25:09 +0000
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

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-mem-pressure regression:sched-rr =
regression:sched-serverlim regression:sched-weak-secondary =
validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (1 improvements, 63 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/47594175794

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/0c8e0c9a60=
25
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1233137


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
