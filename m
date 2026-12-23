Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017087;
	b=4xhmIKN8c1RBn7U0VZtTUlwTyYvLijMufzSfi/K6FzlVkezMGHwzy/cOQ7jzQWVhhUvm
	 YemfM84aeV3f8+qUeYYWAYs1OL03+49qagKIPKeVSVMzK6Mp3tQdUGcGsfaAJVC2W9rpN
	 DgeE7ne7HkPgHLzrgBI19WJkNCPTdtzjDpi/LEwYZn5oCRTlcLb0/tVhF1HBYjmeKPtk9
	 HbLr5bF2Ov7AgYCTQMv0URIzVy257FAb5Veku7kWd1k/Y2uSwMmmw6K+bMSNnZI10SWT3
	 ZPty0u1qo2XlbrBNFwuwz/wk0Gi1yvPudVnCyxwD3bODpZZKTiPZiLaghAeTIQTe26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=aD3kP4bsdLGpCL42ddSQ8ztWC8wXSt5LXPxrQVbSNzY=;
	b=Hmik+Z3LBGuyF6YsBXzoL4ZwzfwjOdjrwNZNI9cF8zQT3ITShLoUAaqGsq2I8c5EDuKb
	 /vYLHv1jgGjNkrPwL5VhIM2Vlwy6qHz9+L0cpDgu6hZL16zl3zWfa7rcFdXLnnVa8mNgk
	 52lL18lpZpbdA8mfdR11bnlyhUIgIzAcVKcqyBtB7DhQaYLyQoGT2IdbsqbWs8ORNDa4Z
	 0maNHrme6cvXAPfVkI1kgusfaBwyEVXlsMBpgLQV3ugwa8u/ITwgXwicXG3Ord0j0UHtC
	 n4r6QvgfQ1+E5mQogAlAamvnGEA9DJSWrOiUPXc8Gq+FAo4HYS9NKH2UQ7nLWyYMXIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqxXYoxX;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3886606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 09:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3886606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqxXYoxX
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-924840cd914so13244386d6.3
        for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 01:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798017086; x=1798621886; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aD3kP4bsdLGpCL42ddSQ8ztWC8wXSt5LXPxrQVbSNzY=;
        b=fqxXYoxXTElg5rbaGmiIrQSuRLeLatcIXlWTen+zhDd0Wsi3tOoEuAp46sLuS4HE12
         OxKj8VEK9swbGp+1kZh17wHERyAUTRsuUF85PG5sxO0qUXvIdJG+mmzkTCVJq43OtYnM
         jnw4COR33lAn4DSYh2eH37+ojc+1fxTcu34j631yCyMD8RjNnAaEpnEcqaKHIjAgHbt4
         sXxhHUDIJx1ZFh+W/gbfrHkc4GYBQWk/QAM5aze5VifEiw/rX09lp7DqV00393qnvG6Z
         oVc7tesiEAOQlofpRQoLjm+I0onai/Svk4yac+qBvdXzuQySQHFbGfW0lJOnhldpwOm1
         CFGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017086; x=1798621886;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aD3kP4bsdLGpCL42ddSQ8ztWC8wXSt5LXPxrQVbSNzY=;
        b=QXNZ/U4bvoOwl9CtG/0YvCzE7icCckdjxIcU70LGYfPk3/U1KtUslBEp9wDgXkUBOs
         SFDr2lJQtd1wBsEcxunUF72ssYxNkC0CvjJ6/YgNb2oRN5QnujIcPPZYx0AH99ytPm3m
         GVGV9ZAxzZyOB52Lj/5VTTlbfXEMKxdbVfEm7FJCJ6Kl/F6sp91oZXtaxpxrKNzmywQV
         eGd9xx8qfSusjXpOUgi82UbUNlTc/g7l68DwOKMxkpiAWbi3RaJTytbjGoQMvrLGz+ov
         iOb7Xzfd5FjGXImfP3Kj7cncNMKc+AQUNjSFBWrRnTt6mpSMKA1cJ2XI/i/soMtrvkEY
         JKWw==
X-Gm-Message-State: AB4q+uGRlU0sXrwTVat/qxAWiHIbgLnI8tCXmZ4CyqdQ/mVuwXb1k/WI
	uVagsFRj8qhub1SsGWbZtukXvHQppp0n0NlNDhreVR1UIVaKfQSh6Zkk6XIr
X-Gm-Gg: AZFdTZdX7XY+gEnXtPe67aVxWKLiTv66uLIOD351FCZ88YQ6zwn85bl3fdUDTHNWeDT
	ORjCPn9UzJ85luqnvYnoFNMyn5f3zXPCb2XvOPC6UPRP+O72I+lm1ZP6q0XAEJ5LpQ2eX6omUmV
	jd06IXWnzYDXhvj71CNuM7nZco4wn1M0rshR3yMYlg43kSRkGimjZBdDcGbSdc4wHt0wPXKONoR
	IoyULtqxm/CHmlFisfB+sUifxpTTmh/VP11GiYOmcn0TVyx8lTj10tc+ZU2CLHNVlUetPmnqmrs
	+7lAi7TzDfuSaZmKwq54BjZItYk0C3qcgz9K34U7lnsDAqpbg6khFvvE4eyd+hmaa5LHriAweuu
	rukk0JKwfEG1ra+J/nxS6saRxWEmuMa25gfZ/8+v5Um/fXbtg23uI666zotZI07RxET9Jyu3fSn
	DYYwUIkXwy2x96YGcZKb9zC/auFeVjOmUBKmvgL9nsFYPcH6doXjpIFxy8DTAo/s1WIh2not8PX
	dpJnHF84q2USL2Ms0AR0Xdl+xMlBwAw7VCj/CL+N4Vk0+SjYWM9jQf8JYyd8pz2teiWeWu0f7vW
	H+EAui1GOlo4R9nSwNNxdiOiCh2+2KzIQlwVSsD1u35gqLVLxBcK5WuXeKBO
X-Received: by 2002:a05:6214:1c4e:b0:924:98f4:da53 with SMTP id 6a1803df08f44-9249fb6d80emr92903086d6.2.1798017085585;
        Wed, 23 Dec 2026 01:11:25 -0800 (PST)
Received: from github.com ([20.83.159.2])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248fb96536sm69337646d6.4.2026.12.23.01.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:25 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Gang Yan <yangang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261223075540.102789-1-gang.yan@linux.dev>
References: <20261223075540.102789-1-gang.yan@linux.dev>
Subject: Re: [PATCH mptcp-next 0/2] mptcp: sched: atomically update
 scheduler sysctl
Message-ID: <8f3a2059-9e5f-ac67-153d-e31eecd5e146@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 23 Dec 2026 09:11:24 +0000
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

Hi Gang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline regression:sched-bbr(4) =
regression:sched-clientlim regression:sched-cpu-preempt(3) =
regression:sched-loss regression:sched-mem-pressure regression:sched-rmem =
regression:sched-rr validation:sched-loss =E2=9A=A0=EF=B8=8F  (4 =
improvements, 58 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/51283598962

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/de8de7a98826
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1252048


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
