Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049505;
	b=e+bo+Ft8JH9MmmQOT5lYFP+6SF4EArTQGajpjFlyMdPgM9nDi5st+TCdrJV5zqNcgnrY
	 dEkvwYL35Mm6+Dghz+0QDSY7aORbJOXYYhVsvyoLDPlgABYq630DxmVvhl5Q5elshTckZ
	 0gon9If/LeO8ZfxZBocBLmFY4awHd/NwNnzmInOfvTreniP4hxJMQzOxplkA+cw5c+NO0
	 jj7aknMNSzSILxmZqMz9ggmlbgiuwXgXf5598sgcbJ9LCC9mf86tRmVxEUzS4mc12zWgc
	 T6+epuOnlwCI+pEFyRTFxRPcz3RPIg/ZUYljEX6/hPClVxBB8ITV2pC2gU1KSI/9Ang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=DAbgPAsbzVmGnPzvkQ/LCiUFmo6vVQ/wOnG4nzfFX7Y=;
	b=niDwznCUq236wiavnnvWGRWYZp7T+AYGiKQPh6gjmW4oXZgtPfWpvI1OS3n34JHW91qE
	 ysZI/LqWdkTFGmYeKdwDlaq65UWd4VfqGLdjppwXYbq4cb84KaGgY/5PYS5JniEO6SMfe
	 ASxSFt7VHBruyEZikNl2qIhGK74TUw/8L26z2c1IqFJLqZ2TD71oL4rK5AD6lWcG2tRFJ
	 Sj2gF0rTTMs786LJHECBEmb+j8Qc8ZGF8HJgSPhRUIdhKnWhfnEfKKbd5OxUgVbpt58oq
	 nPqOlZTBNl6NFIrGWucq0+S/lengWqNErNlcr4bdcYZ2cav3AMOTl1h5B0/5AdDE/HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+K9B1VT;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BB0606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 18:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97BB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+K9B1VT
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952968a0784so208575585a.1
        for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 10:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798049503; x=1798654303; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DAbgPAsbzVmGnPzvkQ/LCiUFmo6vVQ/wOnG4nzfFX7Y=;
        b=m+K9B1VTCyCsqobs6jqArEHJRWjxzY6SdLFytEhtMdZhwjEo2lndpn+NP7JqaAEcwc
         +HdsfjncxsP1NbMjDb3JWlqN23JcUAtAmPapw8DcZoHNfHTC4tw5Mvahr7DwovyItueX
         5d9vUN8dMwXOrGd72ZLhqA0dur9sKy3lLtvXFIRt3jUtS+bLxs1hcGHqQQDgSCQ5cKDb
         U1wgMqUS3YPeBIQ3xbI3DvOLGFCNCtMhtMgNSFittvRE+B0DEN2bpFEZLOqj4gFF7NCw
         8mT6n50rOuDtOUD6IjZbMz/oxagNhpWwbxuncRpRODnirePPZSClPVLw75/3u5ZXaior
         xUXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049503; x=1798654303;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAbgPAsbzVmGnPzvkQ/LCiUFmo6vVQ/wOnG4nzfFX7Y=;
        b=zHDr85A069afGAZDwVIFsdALK5cVgDNOToXpptiXoJzcp3lyKr6OnVZjLy/oKYVMxx
         eRcf+2s/UHh93DAkcqI3qiojnei46Q4hTQnw0U2Okhum21Ti9IN6RSBy6GBTBVlx3dRa
         Rh+A/kWI3s7ftSdz6xpUnnuBoMFZmCy/GaBQwRvPjgGpnAkbMj8QuuakpQpjGpwB/srz
         9Z9tgK9A1zMdIVmANyflcA+8Pvx5WGLjMS+P5ObQkgAsf3BzQbR1ELGT4HfJJy3PhPog
         AbkLibbi8hS83jK8UNMmfS26r4ycLN0oCzo7HWFgWNUXGDnVQ4aOcGlXKMggrlBcKZoZ
         ZsgQ==
X-Gm-Message-State: AB4q+uFs/u4Tzmj25jd2XRU1EiqNxFeXcuZhmr3nvCuI5/QsrF7d/f8I
	6/D+Byz3xAWVFecYF6ED7apJIhTeEqEO0wzcL4GYwbTCUN5R6pqZtsw=
X-Gm-Gg: AZFdTZcVLh4BuXXf+cOmds96NbjD1MvUYwTibqd1fvjnuBd9ac4ACPF9Hg5ypMTqw/A
	xZEZau5O19mY7a1who47DRfJ6TxsSsgquZeY490uD4vNfcxptxvfFc9xXF/1crmFoS+1OYEpYqZ
	y707BGT/Yks46xL2qMYl46K+z8fIMd1NyVufd3LWYq0gKgpH2zJoGXePIz9DYbJFNVKn/U6PyMr
	HP0jtTqyx+YzuBCVHoaJ4LxwoUNZ3Stqk6lBTIq/T7+R63lC0+Ds/7bZo/dxvH0E6Qx4a6XyvL3
	uMoIr/qFK+0rlSHnYdMRAxOStga7UqjQeWbrhgv1al/lfIZHzwpwvGoGKWwGO62c8MfaGDFxzXu
	DS989L7abYRsXBmGYu7eKYv+lPHz0eXbnDRdHxYGbTripC7FSQrdRbaNPHlf+BV48BjKC5gZAQt
	A8cWM+Gk0LmpSHRaTO1I+k5Sftb9WXAzqawlsOnPtdPMCfvK2CRVv5Mn2D5cXcJgsTE1vAEOJyO
	1XuBPl/V3F7qaEzSIDLP7D1WH96oVFZkGNr8f7PLW+vzIy7o2SzPDj5s773nydGSFZ6mthG0sG6
	IA6e+z/SQ46CszXF24ppPp2VgSTA0wy86cMmdUgiOvcfkV1S2naPVGhT1Oq8mA==
X-Received: by 2002:a05:620a:2a01:b0:94b:a2e:7d6f with SMTP id af79cd13be357-9562c2ecd14mr1127561185a.13.1798049503524;
        Wed, 23 Dec 2026 10:11:43 -0800 (PST)
Received: from github.com ([52.188.87.18])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm1107801585a.24.2026.12.23.10.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:11:42 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
References:
 <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
Subject: Re: [PATCH mptcp-net v2 00/16] mptcp: misc fixes: extract 1
Message-ID: <1038788e-32ff-f537-748b-08d646796dc7@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 23 Dec 2026 18:11:41 +0000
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
- Perf: Unstable: regression:sched-bbr regression:sched-bidir(2) =
regression:sched-loss(5) regression:sched-rmem regression:sched-rr(4) =
regression:sched-serverlim(2) validation:sched-loss =E2=9A=A0=EF=B8=8F  (6 =
improvements, 164 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/51388783714

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/78aa8df27553
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1252462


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
