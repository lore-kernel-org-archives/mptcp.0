Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877356;
	b=ayP6ABFUkq63q34Qt/eXG5QHKM0cXkYntQ/8LqV3sEnpbHlQcxGTiKjeElL4Bo8tNq2K
	 q+XyM7R2w9bshnG4oD6P4kc5Z+itWEH0RQN8bAzVPf/NAhRjpilJPYMnyaEyYqfbFVcyA
	 XlX5GVzChooeY1b0VQysOvqLLD5zqDC/ObvLR20ZHpIDhkaeaoTEhoUTmTwHyup7YGjZM
	 29yOY4TN4iBcb3EhSCN3YWFNkn6bl/GcMGmO8GDuPWotM/s2SgedCeTJS1XDRjDP7YqIw
	 kDputvBPKTkcdja32fNsoQxu/mMAHABRIPPOrUFUMywYTpL2KWM2uC9cBAq8EZkH1EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=31xJYIUbf8tgdmMQ/10IWMuwBjuWnw0RLDoP2Ku+GQA=;
	b=uL87ccdh46Sj7x/KtdkXYrYB20IiSC0n/TlJFeHV3fDT5K5XNkGnLeUYI6a9XQH5jgFy
	 +ZqDix+Yy78I0A++MM1orQO5DelQR+hdQ/MncVM+ElbrVXpxQfLUkEJLuW/oE/QJYDxa3
	 jf3f7VVbrl4W+zfrxQhvi/d9t3G6hfFZ6LqyjcS6oB7I5Dl8kfASbPPS5viKlcWOrRHA0
	 FTQosD9OfgZOKHgDpU09DWBnksKWu0mru1jV8b1WDgYqYYRnAcXoDXrh84JBCx7zNTZ1F
	 3rkAtuyWEBdvu7ttgRHPxy1syLeOyRmmcQRR4nLNhsrQtJ7J1ZGk4yQtU3uqxBk/tAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDttDW41;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E52606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 04:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDttDW41
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6d290b10a35so762808eaf.2
        for <mptcp@lists.linux.dev>; Wed, 09 Dec 2026 20:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877355; x=1797482155; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=31xJYIUbf8tgdmMQ/10IWMuwBjuWnw0RLDoP2Ku+GQA=;
        b=EDttDW413q67OpMSqCIXgnOE+nO0tr9fJcOgVLz++tbwGaYP75TRocjtah92SPAGAJ
         z1KoLCV1X7KwZ7YyaHldTwN6D6RD2ehiMHbE+mHkYohLrhEhb5apUYE857Xnn3C0DlVm
         pLk2XJONhk0j3V9EmNNIbP0KH5LgKCApw88pULnUhPaXchFzwHJ24obfhUhen+ebwLPK
         NJO/NnKyrX8TWdyB246NKpNFkHB/UQnDdOS2jc0VaMLf7lhAcX+vGz9/a68GcMeM6RmS
         zdOW6pd1EMPhF9zKikTDbQFVudUNKpbmbQJuWumGCnMeJzzWxtu5vLjAxKDOkW5Pp2MQ
         SReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877355; x=1797482155;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=31xJYIUbf8tgdmMQ/10IWMuwBjuWnw0RLDoP2Ku+GQA=;
        b=StrTPJaNFsNP5YF+oKXXujS9JxyzS5Lq4s9ZBWRunHTIVrS8fnWp1RUxxyJtmaSHKk
         5a/eUqK1DRmW2xF/eJBYWnEec/twBs+xdMdjMGrHYIuNVyRsSi65dwvRRePLtYs9fofa
         sgJedVFDCMEDNI6eeNNbo4G+hQL+qALh9UdQXm0mmQD/t6dl+cIKPZCUQNyhx0CxsytR
         KNQbHBzEQaF7v3zBgnLpHtlJCd716BbPOG7FuXJUjvPMr5Ss7yGAYPvAcn+Pv6WYThBO
         Ae2ilstE3HnL14wkj4syhs83yLdUcWzYJ+1QcCKO5b+A/6Mt4VPXlMIoOsqIyULsXgVJ
         s8ng==
X-Gm-Message-State: APuU4Z/LopDX+udn9gzt29QYfbquX/NDwav5QXPrNbCB7bdabhVAWViU
	Y4AHGB/PryV350oQB7ii2oYQPJkl1bSRPdiJi8TavzE6NaUIObFJQ75TlBlU
X-Gm-Gg: AZFdTZewZRu8ZGAYEymqeSMfvUoQISnx4LYMrKhck/5AIdWMRYXCQDOqDxuTHLPO2jE
	f5FMKbjr8O5J3BfkR9CiqQ7ATkuYWHhxbwOBFs7i72iFeFiTHCTyMfqKljcnOK05I43YkKULBNn
	pN2b9aUdNjINafD+6FKiZUM0bscVVLBAlEpdH11PCcdJjyQUv5SKH92hZDOt/64p/lglKLZ94cb
	Dz9s81p0zk9vthArUMhMBeoebJHTHyuslJbD6tlMkfr/EIT4xx5/6qmN28vkHoz8CtWyHdkeilq
	eWAhGPvIZNvOXvL+ZCXWzwmJ2f2TnLN9mhD3lACCuVTPVh6CLaMqOelAw+Lrrm6Rq2vQKu3MxmP
	9JCRdB/Y6E34MFCd6cmpzQgLN5Moq7Sah9mg17o/B81EiOhvbUH1PjB0HFd/bVTNz5jV9GAW0/f
	W7lkIyjP7tm2FtwWcCdIg+BXv8FWOVqoOJ20U3jjRYihsvRDlAJRt8J6lOYyTkuVn2PhJv/H58h
	ejOOMSiSZHabHk+2PUYM+uJLP56dK6r75Qtvv1KD3RK7Je0WrLMP8mr1clRCGDxbCxhAZaj/b/p
	HdADBobADU5bmSJrHLZ0h/XBjCF4ZkdZlRHV4FcTHw==
X-Received: by 2002:a05:6820:571b:20b0:71a:eef9:f9ce with SMTP id 006d021491bc7-71c29563e95mr2841992eaf.8.1796877354634;
        Wed, 09 Dec 2026 20:35:54 -0800 (PST)
Received: from github.com ([4.150.183.176])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c7basm721431a34.8.2026.12.09.20.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:35:53 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v15 00/14] mptcp: add MSG_ZEROCOPY support
Message-ID: <b1e20d34-c901-1164-0b39-84552a468b5a@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 10 Dec 2026 04:35:52 +0000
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

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 2 failed =
test(s): packetdrill_regressions selftest_simult_flows =
=E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): =
Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): =
Unstable: 1 failed test(s): packetdrill_regressions =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(9) regression:sched-bbr(12) =
regression:sched-loss(3) regression:sched-mem-pressure(5) =
regression:sched-rmem(7) regression:sched-rr(9) regression:sched-serverlim(=
4) regression:sched-weak-secondary(3) validation:sched-loss =
=E2=9A=A0=EF=B8=8F  (5 improvements, 103 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/484657=
74797

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/bc0206cac2a3
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1237753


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
