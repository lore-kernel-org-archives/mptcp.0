Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490576;
	b=JwA4tb0Hvmft/OJMrxBmxUjjk5A+Rqka1KrzugtfPS3NO6e3vr/kxDUCvXt5clFbWGCC
	 qstNjWsSumIzQSfEOHDvE+7xkePjfe/8WNt+HU9cnpvk5/bzX3tIqttQiMe9IlCLKXrVR
	 c54Ce/XwCM0wo0ZGZYI4f2jA2UKWpyVckPemUE3XXz6Gah8NNNgNFiFl6YHUI7xhxtHw4
	 /IlhvA2TiTyiFYyTxiOpSqeVbHcZ+bLAXvSa4g/gt28EzWBAPZEa8/xsm6DELgXI6k+tW
	 DTOkQXoklW8hWXRw3VKnLbJMy2AVGdPnLWFVPjMvagKaCsbNiDubb5wkl/uYuEsfkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=FQr2N2o3ZaAjXCmm+7Kpkgl9rg+Wsq3Dzy7nPcpfOnY=;
	b=IuwbHUvhJSo5DrORL7Y2neHwzByeAnY5xMn0m/qWZr9aXlBpEz6xW0rIPXLIhR1busj1
	 fKDJc2ZEY37TlTTYFBexho87UXD4RxKKKQA2wp1b9iEc/qf6eVoOl+EaPBNZRc0HWtaIZ
	 nJ6C7xE/Bzk/LeTaN1NT//FAM8zzzdGxIIFjvVyskURAQBxLhWxuk69jzPjurXtMfcReY
	 Qt8YLRKu6Zo1A+tkg6vOzBAX5qT63vHNSG1c/hJBlYLu+fhWwMA36ioZXJVo/Ur3L6tzW
	 C5TIXU0G0OuLKn6WZ86wrakiofQrmKWfDHHhjtTQ8AbcdnIHItKxG78y7VGWwgk4Cww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezZyhzhv;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA68606A688
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 06:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA68606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezZyhzhv
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso181316a12.3
        for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 22:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490575; x=1798095375; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FQr2N2o3ZaAjXCmm+7Kpkgl9rg+Wsq3Dzy7nPcpfOnY=;
        b=ezZyhzhv8b3tHL1Dllf1jkCY7BJOmU+Eox6VGYWvX7J4UNIQCpnbdIN2QddU6CWSdd
         42xRMAlyi11hrJbFZ7B0S8zila0C0FzX6TEdOAFJP+zcR2BUtmKvY1M6dBuOy2pq6tT6
         JkSFm9DsZBoLp0y/EREKIiEDdVll3QpU4UiiXdOLRx8KbkHv8xtEKUTKta3av91TMMYr
         mHEpDAfzpz3wQXNKeyuCXy5sQv2vwD7Amjl476g1ss/fJQaiJVLZByZM/eCL8NkyD3vC
         qgnaARr5MJSIqDhq7PHeZ4sGMwO6ikd6wlfkqInpg+U94/f8lTpF9dUzAJXnfsguaTvb
         +qhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490575; x=1798095375;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQr2N2o3ZaAjXCmm+7Kpkgl9rg+Wsq3Dzy7nPcpfOnY=;
        b=xaaPPl39Oc/ZIIk52V/usiTr7/NEHm0ME65qokkLxCBQv6/V9Hfr47NGEJ6Vt+XaFF
         ByRcJuaYn0vBdbeWaV7+5S5fo+b/uShTkkSvtPr1590LQSQ4Ei2ZT47r+wcqgJ+sD6X9
         tL161YMD5nXtvKM2k/nU+3K+KGWNeqcUmsDPawnYJdjOlCYVTW+f5l9YsskVS5+ZmtB7
         zAcizA2Itpz9pCpjuc10oCfIMKhKIBclFkf0Aeo3Ge5YYA++txtlEn0VS+inmIepRiB/
         nJzVqO7nAY7+Zkpclx0Sg4M0VGJXZOpewhoUHxkVlRZ/faSvsvnuSiPAvtRnNedmPHb6
         6hFg==
X-Gm-Message-State: AB4q+uGpiehAsG/iVRF+as4GVHvPpaeNqll6LbHO/ErZpQr3kiscFz27
	gxU9Ya8GdR7oGT2vN/hF7Ld2a7tUquyXdw/dvwB3GNEhi30aGaQA474=
X-Gm-Gg: AZFdTZelnEVDqMlFb0OTshYlXcp864KFtPNXwEY2imZvJYHMm7DIgVFsM1qX6Gor1Jl
	YPCuQh1nq4kLwnX07mjcJgEa4ZavqiJ3I2nFcvQpc9QrNHOlxN3oMvtSroUPJO9fAkAg1KINryH
	lviBC67bBoIVGq+Y3inUuVDnqUtcaP/89dUWMtS3opb+Qp0WV4hOn80XyR+LbEuMrnMlC1dGAYP
	mQU9LzG0OJTaQHHVi/Rc/ObRXKW+n5Oi34ntigRQDydRAC5Ahk3TMuBvGutwV7ZmrOCcvBIQB8K
	0aqTsaZ0uoTAdY8Xa/p9obrh9LPrTArmqGBySN/XxIHas8OBnh1A0RQ3aZLTSqN5c56ZmMYtdIT
	uCCVW/0ogHTIznBBhYcx0fdHeNHy5g00dr8IeuaiGbN8/pA+BL/AgoDCNf9vm+/Jl10AOZthS0V
	qXU4jarbNRvyAMt5I3eiR+dNLoEJCQHJd4ooJa6E2O30S5FuKSGS3IMVaxx9GwZ6GncTbgBi9UG
	agcJ8FJzlBX7Uc560ImlzL9j8P6Kb3Qgdt+hScJJ4C0lSRyCsva49Agc1oJKZf80HdiuXdVGBfx
	222EfuhxcbcSqhf4jz7sehSuRbX85dK/Y52JLXLZXe/j+yD6qyQSJ2PUTDiXGJFTaw2JP0zo2OD
	n03KHCA==
X-Received: by 2002:a17:90b:1f8f:b0:3b9:6bf0:871d with SMTP id 98e67ed59e1d1-3b96f59da5bmr723635a91.8.1797490574963;
        Wed, 16 Dec 2026 22:56:14 -0800 (PST)
Received: from github.com ([4.154.27.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm17195981a91.9.2026.12.16.22.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:56:14 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261217052255.182931-1-jiayuan.chen@linux.dev>
References: <20261217052255.182931-1-jiayuan.chen@linux.dev>
Subject: Re: [PATCH net-next v1] bpf: tcp: Support MPTCP listener fallback
 in bpf_sk_assign_tcp_reqsk()
Message-ID: <c6f2efbc-7180-1b2d-8b84-0b37a997b399@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 06:56:14 +0000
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

Hi Jiayuan,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_syscalls =E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(7) =
regression:sched-bidir regression:sched-loss regression:sched-mem-pressure(=
3) regression:sched-serverlim(8) validation:sched-loss =E2=9A=A0=EF=B8=8F  =
(3 improvements, 78 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/49986466761

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/ccb1e43d8a2b
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1246241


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
