Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513712;
	b=xODqov+vUwLxUElKLpNgFmVf7un3pomVydYDfRHoXwuOxhIw93UB6HXPt6K0r5Aouogh
	 avr5Rzt/8PJacUfk63rWtMzXllSQR4vEcAulq1H9CHz2Q5MXQoHhoKt6KSRLpKkQx6MDJ
	 /D75TnFkUfSAedzyC45KYN0cupbAMJy/JO9XEg91aSG/4SUVM6O7z0RHE8hl5FQrZpBZP
	 FAfldKDHfjSWcGSZYNVe3ko/YNLFICpoinMDuaY3xVLzclzrxe6/Rpgj7fLRoQuvpmijc
	 v3whAnxiwp615uUUISg5/IdFHIGC3iwN430BSTOO3jGyVWuHYmcB5X4xAIuefzM30SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=IIuiPoegpoP7lXHaR78NI5Wixd7lXr4Cw/Vp2EcKdAw=;
	b=DNhu7dlrM7zX3dtL30xt3MpS9lO5xM+ycsKc0r7k3rHj7GSHkpG+Yi+mQ9csj27ygDak
	 CXGN5a1C2ZifA3TRRcFXbXEHdNdnradoJ6V0ZWPuSg9DRRHMZVby5DC8ZujOJ4XODOvzR
	 spIjsdrsct9Ies9aZIv4b5yHY6xO8Z2W6yPIyrfVKjrK48SBanJGwwQ3tlOxlhsWw/cQ/
	 3gqDnb32LB+xyI1Y2gTnAmw8CNy9FqTr6/P5D95T0d+QOTtdjhYRXV9p0GBOfbOJ+KCVv
	 Afm2J83RD/q7xfkpl14EKEaBEVsLWRIpFNkacW1gv3PZ2WGj5VI24pnGBqEPOKEbNWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6cSZqtY;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BED2606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 23:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BED2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6cSZqtY
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso828085a91.2
        for <mptcp@lists.linux.dev>; Sat, 05 Dec 2026 15:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513711; x=1797118511; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IIuiPoegpoP7lXHaR78NI5Wixd7lXr4Cw/Vp2EcKdAw=;
        b=v6cSZqtYmjwQ+rPggEvzQEm5c1bTiev1demwcpM0pnp2LndoqM/7UOdmX6vex6i4fC
         bq/Rj4HeWOxK/Spzjb9i6P7OgaDlSJKZSLntMiPFJA8uGWxmEUa1B99eeLEy4PyImckB
         7Hifpf4hCanRm87EhlH9tfiXrp/hPbldVinJUlQKtRuG0yNaFG0Wb6oBS22CIVHTtVf0
         sSSmODWoPmroUTo0qY5z/7BR44qiWWi+NouJg+nzLYzmfvwsURthm+2pkX0g5L5LFbZ/
         voIdr1vstKe7kZBAFw1VdMWcD4DOk1Xg0WUwQnjv1kXoMlnZ39SMfFLx4lXyumWeDfl9
         jukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513711; x=1797118511;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IIuiPoegpoP7lXHaR78NI5Wixd7lXr4Cw/Vp2EcKdAw=;
        b=fZlwSsoXzltZ44JQgQd5AZUUtou9JZxNexqaCmlE2xBgA/7hfDQqVlf4HaApX8J3Sg
         w29MSn4D7UP8vNDnWSD+TAwXELVYAEbxEdX0f8QYNOVUU9px6eg/3GrA4bd+yujsqn/+
         Rs2E97kb9QwiFIsDVOSHb2QmWvg/ZiRupkZCvG4iPW+hLlPRFcJfb9oKf8DW0uAcw6Bs
         dj3pkp5vGALKFRVca7EGQx1ts6QTI7tbfbJMXlbzKymFdIPX+27Uay8sWmq/NlMCWAy2
         VpAigLLFwMJgoGzGIXEz3B4xXQrAr7QBffmd2myHpeSkzxDmmTDHjPr2oiKaK8CZ1eYa
         j2uA==
X-Gm-Message-State: AB4q+uHCHGL9jbzeYCNjut5mo/lt0eUpyLQ836QSlck8ieEJOlgbRmjr
	9MiiBNGwPCbVdD8AYAqLkPr51kkz3GJRLqmkGxzyBN1ntckV21wSwukh7SjB
X-Gm-Gg: AZFdTZeU797YgDax7CIDnEjcokJ2g2/usguoG51MvcOlvb7oFLbIp7ioOJ831+CrLH2
	O1HhmBAbzl2u23sLFovBFpTOT7xH6wTDtgwQejfAMX1OzmAzCMUCKwyGBds75lkT0gRo3X8JUf0
	DWLaHsblmv1Y92vKX1LcGo5t3CPQiki74rQqZHwNUcLW6obvQ/QfFBUhLit1mVHFml2prQqSFr2
	27zfVY959966TRXNWFQd/79MMf+oBf/nVyjknqQDrptAvmXEVsdR6LWp1Ey+vH1sZyLa0q/Uan5
	QVfXPwbo3DdpbVSQSFvfUVzEpCflr6J3kMwch87EtgyoEfzc9vqLAb+FxSqr1Zw6JLSc5VMe7Dt
	liHf6Mta4iKU8z1t0Sq6Sag2Dh+h8lRPOIdpBwO3l5+wHk2plmpGayTM/n1oNzB2/MUXS+5WlFY
	IVSe4HidZ45ca1lbcbh0RbgSl2keYysDSEFUF2u9QoW5b5I+NaQf/RbIJE1a4itC8IiHA2IALZU
	F7eEaU3SVXmLxlJUKlTY+HYLR1n4/o2Ns3YS8vUfmYLSiEXAX4TJGDwBn86pW93oJi0i0z25aq1
	2+elbDv1uUwVV2Sg0y/SRxpj+Qz0IKtceD6bGMuwfFPr6xrE2bUq2rJCFnIN8FgMX1gPlTeqKhB
	mmMy7GbOQRxaTJ9dQ4Q==
X-Received: by 2002:a17:90b:4c4c:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b5e05d76e6mr5895697a91.15.1796513711334;
        Sat, 05 Dec 2026 15:35:11 -0800 (PST)
Received: from github.com (ec2-3-42-157-165.us-west-2.compute.amazonaws.com. [3.42.157.165])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm15283396a91.14.2026.12.05.15.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:35:10 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn>
References:
 <29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v8] mptcp: count the DATA_FIN in
 mptcp_inq_hint
Message-ID: <f09bb38e-1162-1b05-c80b-2b2e52d7a68d@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 23:35:10 +0000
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
- Perf: Unstable: regression:sched-bbr regression:sched-cpu-preempt =
regression:sched-mem-pressure regression:sched-rmem(2) =
regression:sched-rr(4) =E2=9A=A0=EF=B8=8F  (1 improvements, 63 new outliers=
 to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions=
/runs/47579149589

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/7f984e3eb34a
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1233100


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
