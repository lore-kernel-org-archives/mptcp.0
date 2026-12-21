Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879033;
	b=aDmKxPvnUW8sAJsUKv1RhN431RUu4fRyqfaKPy+NVfy2DDfMNewD72Nm7BMHwRjVPTEp
	 H3xT4yXo/rWbk10ZDDv2OPz7qlACnL4mI89NedRfk9NV3ppw2xibacNm7BBHj5udCZvj3
	 iYJ9C2BxROebthD2PmDycT/hP9NGIWSxgsxjX+RflxM7OAlhlNtoUsa83N0//BnGyGsOZ
	 BWSGzvCG9bbrGSbcT6VeNwYqkqR2st/iv+2YNxcGAGPFi7lHB5viKmMoNdq41B7kVVguh
	 HwguPJo3zHAXvAKAYYD1u8fw+4Ec7vIykheFUf/CAlXJ8q1GaSKpr5K64cLB+QzSmhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=D05KXCorrKIONpReHAF3RBxGbQVkZnzglS4SEsRxg4Q=;
	b=UdtRiGaI2AINz6gJE7gZmIINPy/WTflLVAMZ+bF6rWl7hXwzy4Vqp15iLhHbkGf9JKVa
	 XdPOIYTvz7uvbzLv6GmPqWi2ajYnqRGyKw4vAp3lyh7ZS2ZCeAgdGD6L7g51YJu46WFfB
	 0gzyDamICjn+K0++yTtZJsYpdWpn++TnCCyGBb2xv2JFWKyJ57l4Rfkg/l3rgGWF+VLHv
	 5bvTQm994fRICvNYwGi7hyeMELs5Wp1IfkgIOTb5wafeMVqkT8aRZaSNnn00mqZT9WJWF
	 lYdZhxm90KwbmhzfUiONUtklU0HEj10XMAerxq2upq4brsFu+4V86dr1/s/ThHTiD/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpHR8tna;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BBC606AB00
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BBC606AB00
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpHR8tna
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso593916a91.2
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 10:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797879032; x=1798483832; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D05KXCorrKIONpReHAF3RBxGbQVkZnzglS4SEsRxg4Q=;
        b=XpHR8tnau5QJIY3/hmD7oUkWSB1otPX6rE71KclreGXs6ZQKQgNOUiSUYz7BJDGtcS
         VlbHHm5+mpcwmjM2HxRf2dN0YVA1Zc5umckImdR+SKL1FKMhIbTVfnPKRbaGuY45O8IQ
         y30Vm5OCxienUL1OaS2g3Oc79X/N8JsRqgz53+LCYZiQ/Zkx6SzTHzI5ewVjjgMz97ZJ
         Io79ZdE8UG2L5Fghc0/rxle8vjfg8m3WzCdKHLmCrGxsUmvYtwMm5n7rMP70+pPKFzKh
         UNmhA5JPrF+A5RO12btaPk6edYsSrA7P6ISfwooYNdsweD++hef10Er8Xy2lEo1icvsv
         EbjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879032; x=1798483832;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D05KXCorrKIONpReHAF3RBxGbQVkZnzglS4SEsRxg4Q=;
        b=c5HmYnB7IgTXE5aKOtTsGD7GBfQlaP8MUGELj/PjT/c1p2+5mz8Y0Ko50XVMNq+UGu
         SSljHBMB9CIjynOIvJ2YL4+NQYz23zcsZBURVNKpaZY8uwIE/iVbUCymhpMGWM/GQtBq
         ZHwRG40STCtcCY0G1IUxu341TKsg6ASQQi1Ili5Ht050h+kwwa6HM8HYHzvUOPdb1Mv1
         6r6Mey6mSvPfZ2Ng3D4+X3g36P4iS+61DNThH/GLLYYb2vVhDszIlv0hkWp/Q3JGIh7A
         N8Opt2cVWBc0llBydaukb2HwX37D9NsOJVkxxqCcijRDDHK87l0wPBsDXdofFE29rR2l
         oChg==
X-Gm-Message-State: AB4q+uEYgBEtCOh5h9Nv7w7YP9N63O5Pa9Fs37a6qHFvuoSu7uBgafQz
	vDh7A3CojZo82oE0HLh/s5Jt6AZPYI39N4G2CsWqxS7JXSdZkFe/oeN8Nd3N
X-Gm-Gg: AZFdTZeqfJMQ2LauKWY0ttPC4Lp+XIAw0Ks7R6BYSvhUudCOlMBukCF3r1C6Ci7vyVC
	g8anC/DScblbR+9apDXkOkXIQQmKmap740t9Et7ok6W1xQcbtvUcLY6+wJoF+Va2hdk7aX8AMwh
	UAjju34byl5ixQpmcUiOT3j+nTcREMpyNH5jZlMCtsvnBAMvDUbIscCWK8/pyG/Numzg65WtjGl
	LR4QDkFyfDhsFf+tkVQLaPR/8wPMgRoir5vgQw3PChLIkAZ69CFjsWAWDu6cPYEj86h+UOyeEBy
	iEjsaRwaeGAaz4WT5bWITLv34uw+EghfbNiZ9mdhmemhGCJQlG4rmSVWrSCVCG7xdvTtv84qvNZ
	FIKUDxMFaDiy+uB+CtUUYruAkfXqGdsRjFlLaxlJ4olZC//c83xR30kPbnZiGAAZzhBc38+jgZw
	HpG+kpxKarLpOSrJWuvcb8I7/9kW+KKPM15fIuTy5740t9fDSMB29af1JdKcB8Hf3caOKluof4q
	/QfywGUxFWfJvRzMKafOonH18Jg//ocYYNbmth2IyyK7nQ1wxTtMLBPVqYh977OYzwX5ugAGk89
	VWsSZ1/WJKh9KAqrYKc02svHkuQVxsoUogDXnMPt+seP7NhO0pmhg1+KjXv9tcoY
X-Received: by 2002:a17:90a:ec83:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b9b4210ad2mr6050369a91.48.1797879032212;
        Mon, 21 Dec 2026 10:50:32 -0800 (PST)
Received: from github.com ([52.160.160.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm13714317a91.16.2026.12.21.10.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:50:31 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
References: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
Subject: Re: [PATCH mptcp-next v7 0/3] mptcp: options: MIB for invalid &
 drop suboptions
Message-ID: <b4871cac-fb9c-64db-6aea-6c7f3876b7c0@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 18:50:30 +0000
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

Hi Matthieu,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(4) regression:sched-bidir(8) =
regression:sched-loss(4) regression:sched-rmem(3) regression:sched-serverli=
m regression:sched-weak-secondary validation:sched-loss(2) =
=E2=9A=A0=EF=B8=8F  (1 improvements, 112 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/508581=
82513

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/94c3c6865e6f
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1250516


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
