Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548118;
	b=MzxfnpXIyXSwzlCmFcwLrfiC2j0XkZH7MJkaXWkJ/NMs5EnFB3dOkgLvnUUahxJuVEqr
	 hDTrEMVfVbVhSwCXnOlvuLt1Lui6zuvAFBWb2NSvmGKJnbGcFGJebB8IU7XV/e0molx0I
	 gX2Yv9iUSo0OZjRr9P6CT6bXfzNTRYY2S4MFm4KZGscS9RgKJ1O2Io3AG+B6msChv+jW2
	 HOAw+mkY8Pxpc/zqfX6eowLvKbDRF26/VBsdb/8QsaGR7deZzDW2b2QWHo+NRf3PD2ESN
	 djO0SyYFR7p+0gbU/335I8+EErliRKUZPY3Nk6Z9E4UvMRma/V93XBuJQwb0bZZSDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=qqJ3sFxEU6aXtC4yz/8jHbBinFMLBk9vCus/99NlUDQ=;
	b=Kz+4vpEdZyRwmm3Yi8PCnqbAG+9HZQJdQlb0qBhv30+KcUzufxkhMxFs5hS3HgnJynD3
	 48cf3xMAO6etY98yesLeBtNAqOARGvXJ97sfAftIRgZ9OR+YQyGR9IP+GOu0ZrYFebpXa
	 mtVau1LfZh+scaprj7/AmhBIR6oDc3qwHgXhEe7yW+ZJ+EVr0am08XwQ0aZDbbm5EPGS+
	 Pbwtaj0eviQbeU/I9WXBsYhbXbmjMkusSa4JMkg428TizxH1ba7WjLSmQCJoRTmZwSBfo
	 cVsVCjGb/LSw/xwHB1rJ0n+zJKwDoky5qcUBnisCeuk3rcZLx1yhLMDdii6sr5Tjo7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBMMnPUz;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D7E606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 09:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBMMnPUz
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1532881eec.1
        for <mptcp@lists.linux.dev>; Sun, 06 Dec 2026 01:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796548117; x=1797152917; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qqJ3sFxEU6aXtC4yz/8jHbBinFMLBk9vCus/99NlUDQ=;
        b=nBMMnPUzWd5aIvb7Fm4Sx/iy+j+fJDddQtYrp2Nv7aATKr4NNuuIbJyIT0NJbznUlX
         AkaM48SxM/trfhpf0Bp0Ky4cx3+FhvvHIYQLm8s+3CsChDeTRCOvRpk/WF8wsgDPlPZO
         cP9OABkgOvvpvuRE5pfTjRy4ENhzdvKlb1U1MO8Y29i0yDEuHP+AuwjjwCy3HOx4ck5i
         I/y4bcpvPCxNAC7gVJC/zx4sBLHLus9qWB8/n9Ve9zsYtqc1tbEAfz+TWHtpGfqwVG43
         +xP4R0kshu3+VqxE5f4dpOLpLkFeDuMOTfB0R0uyRS2pu84eTSF1KWevSBmPFjDudfLx
         2WTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548117; x=1797152917;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qqJ3sFxEU6aXtC4yz/8jHbBinFMLBk9vCus/99NlUDQ=;
        b=lXh809mZZhSvttDrkI+HpbRRTyHiwGZnGV6BJiW8bNERi4kA2KPnBKX1DFcynsYw96
         UxAiH+JJeSXsUaBusR4YiDgosqTqEq4Dm1YfbHdWlFAs4T5IkqLNbBUd6FS7mwnDi92t
         3oW9h/NYslJgDekWuTBOSDl9gQeRN9tJrU3FKxutbXVejOKQt4C0OGZYdDrt4bjb4o/9
         Gb5QnNJVyWgd0A1Te+VhjNkRw3yPF3glLq0Wy3SRSPV5GcQA7sNTx5/JCTYIIQO66fTt
         t3+cD7J+SwlHD6PNpJXuStZ4Esdwlp0ut+Lh5xsJXEoBYK5nBYxSTnsRfZCcpC9ow3gy
         iqZQ==
X-Gm-Message-State: AB4q+uF5jm9/GKpbsIhLSLhSnx2lrlxLwLVBfpi/ubU7MmuJ4pCdc13y
	tFiKi14M+SRa3HZqfxaZNHNV15Jk6ZcD3YF5qW2HOu9GRG2Da7joaJs=
X-Gm-Gg: AZFdTZfQhcHMtHgT2skVYgmx9AMOum2vvIXP4LAODDUf2EBCdKK8k8YynPQOiES2PwG
	kRM5E1OhkvfgjqLhnMtNg+NVdYPc3PtC1PJSZ6jfP7XPENHj3wke4Kn9od7GgGa9S/h/Ss9TKwT
	bCN9Nxlxgr0YsgfELmUIhDZXtZL0NDNt0X/qzAaahPTr0NQDxjnOOybMsy3G8qaE246opXmos/w
	+o+kB6iCK9i4ezpuD4JfeUNX/a7npzDzJstfOUnaNAchbJmWgHWjIFOtInwt4iAP+MzGA1eDOwl
	vHXcUqlOQcS7kragmhQgiidl8XrzEsncOLd289FNouFYvVuFIuLlld48T0MJiPI9QxlVm0Wznf2
	4rfKNaZEiigIcx5ZV3NzWszttgmFCtNUkmCP2SLT/TEdVzflzAvTEMNDwhyXoJAyfEnQKYfT8az
	59EzCo2UGjXN75dQ9VC2QZYhfBBaqvPNPIn9a2USUT5jd0i/CBD1Rfh3o+4iq2ROWPB0PF3tQqW
	juvFlwN2rPIu5mycKiMSYUkPgPbJGlV03BsnlpVnoF8Bs7b2wtS3kOF0GkVbk82qh8fQt/WGIkj
	lr1G2sJ2GW4KKGfR4VFOa5rty+CF1LSJgj4n6VpL7A==
X-Received: by 2002:a05:693c:41d6:10b0:387:4fda:8134 with SMTP id 5a478bee46e88-387521b1308mr7191426eec.39.1796548116536;
        Sun, 06 Dec 2026 01:08:36 -0800 (PST)
Received: from github.com ([20.171.123.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28477426eec.12.2026.12.06.01.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:08:36 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <179654229702.483753.14916978481562491065@skku.edu>
References: <179654229702.483753.14916978481562491065@skku.edu>
Subject: Re: [PATCH net v2] mptcp: pm: keep port-specific endpoints from
 becoming ID 0
Message-ID: <707307e7-6f74-ef90-5de8-5cb129b807c9@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 09:08:35 +0000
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
- Perf: Unstable: regression:sched-baseline regression:sched-bbr(3) =
regression:sched-loss(5) regression:sched-mem-pressure =
regression:sched-rmem regression:sched-serverlim(4) =
regression:sched-weak-secondary(5) validation:sched-loss =E2=9A=A0=EF=B8=8F=
  (3 improvements, 63 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/47627703800

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/2bb365bbe400
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1233268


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
