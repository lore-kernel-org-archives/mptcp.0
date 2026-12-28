Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487480;
	b=e61lvzVNDxIAk7C0CfB9OXv2L461l4rB4UYvDTEzg4bvCQwqHUe2J8M+uUOalYCX3TOS
	 W3CqbhloxzvR3Hv1vxYfTwkkKd3yQ8E/kPSAZWHsEJx7jUX/fCFbyvvp3aMQCRJQBlLjl
	 i6G3jqQ9YgubBiYEG8jWmsYD4E26IROSENhFJUenTUMdPM6gcAZajVgW6FKSw3mTvY6Ux
	 7Ws9FYfj+ZR9kXmjovFlqeDLBLR/piMlSs/oxO9ufYy09hr7ZSu1QEnnJGhi5UmERIz61
	 klEWE78Ytegbu0oiesBqTZeHTFZVq5B5G0Ynwv4z/6BHYTG55s33KcGCVwjkCD+MI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=h83hszAcYQrR6zeeDYBUWq3I41N1MQ144Uhmqyjudx8=;
	b=WeK+co9Qb0DMWR7GnoYrwj5cMwQoGfRKkwy7JDaxWR+wEKAWcmqXY/nC4+QwDo1Pg4BU
	 /zCEnmB1275b1XC8f4ORhs7/JDu6PlM9eilwXO5/Y3JL88gJugH1dScBSUWgojlT9y0vt
	 +ISXHvI+jagzxG8apUILYqm3JrroqqNym2JD1zr6nlsuFzsr5A8KRdMDrdTVEsgYqjNri
	 /jdkKpn7lEQ9/ue4xmuc3qMjfBq1cdStKeAdsPcrS6CwqeJ4Es/ykYvdCPiobQO9hQkwu
	 OGh4ORAmPz/lgHXceHTb6Da8obwUmxHtrXeaZEy3Dmjfe13w9zxX65uTPn2S2ItpDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJdxoF4O;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4252E606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4252E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJdxoF4O
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so2982485b3a.0
        for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 11:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798487479; x=1799092279; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h83hszAcYQrR6zeeDYBUWq3I41N1MQ144Uhmqyjudx8=;
        b=oJdxoF4OkU4auJVMM2/g41UK6dnuema+QMUcDgePiDzDxEMq3bp47hvwfmFd9lkDNM
         ewl3y0vMIbN19AouzrrmDNtElIWW+hQhz3KIXYH8/G0zndVAEwqhyKBDATPtd8DFTiia
         7JhjviefpZGcqwI1rY2Zew2x0Y+wOJdzraIhhycssduA1flj1slZyK4uC+/IRiuCEyDE
         QbLvao1SJZ8o5mQL0R6AbHDnVgS5LjWIBgMc6vSC2NxHi6GX4EFEG2EREZA3YtjnXCCX
         hat/M42edsoSNKtLmDoFlmtcgCXExqg/o45MQOVD9THQ8TicPITp4fVYMUpMccKnjMdT
         iaGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487479; x=1799092279;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h83hszAcYQrR6zeeDYBUWq3I41N1MQ144Uhmqyjudx8=;
        b=BEApQiX6m2m1yFFa8ibuYfFzcLUuA+w136xZ2/6w4BDMMJ9v9tYnM+cLURyFIC75rc
         xTl0UrEa8ETiaXsj3d/jTggyc6PZPjniQXBLi9+Y2NCwV1x4TZwakxs/08dT/nCm4/0g
         P5mmnQrLii/zMGhMcQo3NZ1C6Rl8cc6KHTHrc2gzhEDctcIJxUmU9Yf5S067IV2qfqxl
         alIQ6z/RVeB0+CBdsBSkeHWOa2mTvyfQcpJ+tUc6hGjpfYd+mHgtor5Wd5yAaokOvL3T
         +mValowAX34raPQ/h6VNVih+rmjBzfkN7SrD7lbpFsDTtdizjSyltCux0yaKjiRzcXqH
         f95Q==
X-Gm-Message-State: AB4q+uFjMYHrlWR1rLSq5B9nTITtIOgqASUYpuWzBjky4Ld/tTFiBa8b
	c8+uTT5T3mWlYIoHEDfQMX1iyGAfBsRsR/kjMqI96MGH3aciSELswLQ=
X-Gm-Gg: AZFdTZfBFqXGXIqrye4eHkrxztVE1Yeaj1aoEabVuSCeBoFQFnpYiTkN75n1iz1e9il
	YzODXMXpZB6t0MkkG4fNryVrD4Me0TeNkqQesadST3lT32XoBs0I4YG8J/UkjW61zgAb5bDMIRo
	qBXzNxuwlntYGpweh/4MPnWkAqFz2btqjB+h3VertIQn1s0DqRvX5IyolSq22zv1iWVmF7cySiD
	O6vR9M/cGQ1FIbo1iJXTxv5PQnqFECatqFecMzG/l4r5hQPVYXS79z9IBjLN8wJ4iu0WvEG1aFH
	ZM/5Jinb0o+KjalagPyt9XtTL4lniEdLfrRgYNuMR6V+xkkV8/QgHUOUYH6olzGHn1IiNTs7Yip
	NWL0Vynxj/NweXeSnuGja0Xila5PtvFM4mEaLDfMXXU4kwQj4xue31S+6ToGUBgatybQF7cyuR2
	2xtSBGyDinRos6XYZuZcskc1Xdc7F8lVWdwGfOf52hA+hNDoSoTKPmIKqMPRBt0XPpYVifpmv6F
	R5NwqW6pYiC0RLdSef6vIcAbQjWdBSkeAWVraBwLNTrzREjrVb1K/UZzt6a14HuZ4Ey+sss0lD9
	qVlsKYkvIFxBAnI6uz6m5/1LoGxptS6KZ3HC6FnyHhjiVQdzHurvjMUY0SvQzOvdtEqGee76ZIj
	mwOlptDe8Xwd0Yo6DYSNJNrn1wLIPmouAqs5WfYjkSzMH/CinsxyJF2AUUmybKw==
X-Received: by 2002:a05:6a00:e0e:b0:88d:4241:9fa4 with SMTP id d2e1a72fcca58-8f274dc1b5cmr12194609b3a.11.1798487479408;
        Mon, 28 Dec 2026 11:51:19 -0800 (PST)
Received: from github.com (ec2-3-42-157-114.us-west-2.compute.amazonaws.com. [3.42.157.114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm20941820b3a.39.2026.12.28.11.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:51:19 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
Subject: Re: [PATCH mptcp-net 0/4] mptcp: do not drop small skbs already
 acked by TCP
Message-ID: <9ab34410-7a1f-2540-8f7c-f137e1f0bb58@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 28 Dec 2026 19:51:18 +0000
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
- Perf: Unstable: error:sched-mem-pressure regression:sched-bbr(4) =
regression:sched-loss(3) regression:sched-rr validation:sched-loss(2) =
=E2=9A=A0=EF=B8=8F  (1 improvements, 66 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/523628=
51150

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/099a1162bab3
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1255610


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
