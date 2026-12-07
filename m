Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680731;
	b=DycvoZ+AVNuPUvpbxI8S98m3IoR6mAEyGngAqLvNX0N59ArW1NX+pBXOHtZtCnRz6ubN
	 kTei9Vdqshn6IUVprNboMV3b9iUaqs3prDQ5Y9tRHJa/7XTXmMS0uaf66mAZxX8J0m/WK
	 JjlxsnX9Dg3r09k1NtSLNBYTEZy37qNFLR8l1xTvQbybq91sCBPakSAaUsZR6A/2w+RjZ
	 AApA/tWmjALG6XBWY0OV25VVWeHSHKBuTvTrZZT0UxNHL+hkBG5GdRwVZKtpuWgrlXeGI
	 L7vthotBaXNvx0eexfPVwLjtuP54Ueu4Ri5PYgGRDW4Wa9zQ+gIUsAO7EBamnr6O4yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=vPJwu+KhdGy3cbCFT7lHxyJSXXsGpAhTIBVCRdgm4rU=;
	b=KBE8kAFT+BX4PfyKDEm44QXpvlLbCXWfpYZCjvSCNH4bG4SjXOmih5Iab1unit6CpR62
	 N3ANNmRruHbj6FRQUESSSEspDdcoYx0wzea92htXtYBTa5ejZ2+Bgtd3IAklg9mgKS1nL
	 /FSO9YfoOS/WRxOveLvoqzjRbAMhOqKp7K1OvvSXYgoAMWCFs4V9JPGNRxUpZIK3C5AOB
	 SmzOlRp9gjQecwnhtXXszBTpbU+Nog1uA3l29zBhvAZdzy+Og865qQAGSsd3xoPGi9NIv
	 NoNnTBsM2pkF0Qn7hVYjwR+postNm00ZTbG9oSzyZhhXawDOUAKkK3B8e6md5vBKJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B+3BU/UZ";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B2E606A31C
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 21:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B2E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+3BU/UZ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5364042eecfso947501cf.2
        for <mptcp@lists.linux.dev>; Mon, 07 Dec 2026 13:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680730; x=1797285530; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vPJwu+KhdGy3cbCFT7lHxyJSXXsGpAhTIBVCRdgm4rU=;
        b=B+3BU/UZmNjBc51zht+n3aQtAeqGQg5PV4/Ps9WkAvIQNZ2bS+YiNZQwzX7tspUpSN
         nCgmEENoSoUw9ABZnHFcfXQ7Kis0HFh3G/pzzY7DeiNNdi/A8y9HynEynP9WSHYK8qpg
         VW9nFlImm6oTqwI7askNGX1w9s6HuVvB4mtQngrQRG43hpA4BUkCTxzSlToaqr1fQSiJ
         TrejHnkbycm8TER44bY4vabBr8JrtBkJSdrmlzbdXuXUl/7/T3tSncpTHMqCmx+fYjMc
         3xZ+qJZwRKKaYaDpZWaATywZDpl8gYjY5DbMCvdb7uXpY8Q4rRI60xKUSxmdmoDSBOLB
         NGOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680730; x=1797285530;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vPJwu+KhdGy3cbCFT7lHxyJSXXsGpAhTIBVCRdgm4rU=;
        b=EnuWFZQAvzfEsDlJmR7uYcpDlFS9UcTeNFaiMuRpBBaECrlA5yJrqFhYTA7AATtJXI
         DUmLgBHPOYsMfBg53JjWN498IlvHE5CyzQBAhKgp7ykTlyejMeo+mK4cWLEyEKe4r3yY
         nFLrFG386RxOHDCEveqfkXdOxs4J67uwJ5MSK0148oYj+ngyecpJE2Vi9BzDwQpjaAPA
         u0JTHh0coZsMtetDLK1zg7fCILtwi0g3aP3axU/quqbdwSa31NblnEUKRh3rcQrhPl4n
         jPZ5xcwACFb6ZghtbnEUW83ZYEG5I7JomzZmxkvY/rybkuAaAtnOZ7cfNTAkxITGKACD
         tCUQ==
X-Gm-Message-State: APuU4Z/drZwvJWAccamMnVFgHUmYgAXxhKDx3ytFrmdHiq6m8bnHSYgJ
	J7LSIPn1QBGAOhIAabxdMiHZflPQ2BHd7MgnTtg0xX1DZYuUrnhRBZ8=
X-Gm-Gg: AZFdTZerq/c8qddcwUOiUY43UUKWX4Z1EI+0AYhY/TzvfXxwHW1w66mSvvx/Y1JWS7B
	wmw7H1rDSpOZtgNhTq7aGz/sIqzuKUAEWskUr2mqwqdA8wHUZedUnSk/1a95kOVtRZRCZJPIWbU
	0hV7KYBNPUr6W+S5LlQA8fWuWRRzCySGtfNs0BoiEbgjqTgJexbDo8Tq8Ycv9XCq7q1EcaMhQLG
	S4h5GivXxCxXa6FHm2Ze2tVWrCEPrKIyB6vd/PkSIASXXesA0RVxyxGNc70mVqAfNj6qZKrDN5Z
	q+d5TJ9uvVqGpHnnclR1Nv7OSR5MlyLG8DzKsLCgZ3flvcVtZf46gcEweecNY/6UyQfQ9npEb3+
	ZH3bhoB2mRbg98WOVO4mqxcbKUT3v3fwnhUsnJpJiIMq/n3YfDIAEMEJuN6lj6WHANgzOifjPYj
	w+Q674yndHyX77e4P8b48PRzoO0eJ1YMWPgN0xMF1JAjMSOABvSe8P9Ju6p9giw0hhNHo6KS1rY
	KqJTzVomnH5dliTV6AfayRCyl9Ei5UGMS/cqV6fP2LxfAVIVxyAd9Ky68japH7aqOv5KIbERRaL
	CcU7ipYs6uqzIMq17MCMee9nGvEMEV5YrH63i+4=
X-Received: by 2002:a05:622a:347:b0:536:72b4:b835 with SMTP id d75a77b69052e-55e38d62e36mr170715311cf.46.1796680729724;
        Mon, 07 Dec 2026 13:58:49 -0800 (PST)
Received: from github.com ([20.42.9.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36563debsm101243731cf.3.2026.12.07.13.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:58:49 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <179667007695.285824.12551496470670154530@skku.edu>
References: <179667007695.285824.12551496470670154530@skku.edu>
Subject: Re: [PATCH net] mptcp: pm: reset MPC endpoint ID after flush
Message-ID: <c9eb0530-f800-a550-b6b5-98c6167ad9f2@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:58:48 +0000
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

Hi Kyuwon,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(5) regression:sched-bidir(2) =
regression:sched-clientlim regression:sched-loss(5) regression:sched-rr =
regression:sched-weak-secondary(3) validation:sched-serverlim =
validation:sched-weak-secondary =E2=9A=A0=EF=B8=8F  (1 improvements, 78 new=
 outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-nex=
t/actions/runs/47919827311

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/5f773bb40c=
95
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1234932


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
