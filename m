Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354838;
	b=vsGVYP699S1YJRbZKRVKm+eC0QMxqjLoDtYrXWDZmNvSnHIZ6YEIBzoprOsAiiPjm4iB
	 ByvgeSpqGguIZ8CwqQNgeE9WI6mmDKR6iiMSL4pT2hy71F6aPDr4qwaSbMryGCNEGyMZB
	 JUqb6kLRDhaxku19BJvp1mlvXtysExyDZKpWjvuMLrSTTp9w6bU/VYAzwvuZ0g86mnDhJ
	 FHwBV/JyL9VtZyu+hk67eHOkID1eXmu7HvlCfTrcjZ+6gnX6ECcWbv/+F/6Nic7FBel1i
	 HVD86J0r8R6l0ofS74l2IGGpfqouDC3CxgtkxZPa692zT+yBWWHvdBadK36kNCN8gOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=fUTg5HkGbryR0sTt71xCO6YPisy8wuTjazC1GOIAY5w=;
	b=1YtmJtA9/hA5j7M2tbd6sbxBno01kfoS9MS0acf7oqAohPlq/fZni1b9a9bjzjDVatJQ
	 AW8FlrbUU7i+lVNwd4jIPphN0DtXpA0+yLflKQea6cxz4kww+/rIndrdYmLtWQI1UYAXD
	 0QwnUnHNJajbvVexCEdUzKHRYtn65yYj5Pppq75H2eUkpJZNz20xtSEFMLCvzLN8+WX5F
	 AbODHfH8qONBUwVY8b2eMsfoo7LxNpbG8KSeb35ERhaMA9qiK3fw56LQLtn/vGYg4gKys
	 1/ycj+k76gSfHzcs2g0cxSblO3+wfDjByHsWnUuj/780dto5rtkZ5/IQJxAp+TnDSFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCqPqRL6;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42947606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 03:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42947606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCqPqRL6
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ac9e15640so169753eaf.3
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 19:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354837; x=1796959637; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fUTg5HkGbryR0sTt71xCO6YPisy8wuTjazC1GOIAY5w=;
        b=JCqPqRL6IsDAxr8MjzklnvetKs+V1XlzygFB8sEZ8pcfirHO0pPfcTPnKCaXj4wgk/
         btkxOIVDFo2tD+0P/KPmfUah6Jfzy4YOUAH3D/q6ADL/+E+jCBnptWYTo+2e5TXypBBq
         qGl0di7vDQgIEKMQvXHNpMblGWd6vuxA+zXEg5fqi/8TythuOaXnVRBTtodFs3POb/CF
         yFd2OWmLF19K6xWNEbTa/HjtXmgv/fVQzeVmZSVrDZ1V73ww1UGHAPkiA/bJ3jffc8dn
         Rxe5riApP//uuWVD3DqClB5U1+xxjcxKt5IGXeQ5aBrR8mROCUiJ57ZYBRtPZrY/JAcC
         TGCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354837; x=1796959637;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUTg5HkGbryR0sTt71xCO6YPisy8wuTjazC1GOIAY5w=;
        b=c0TbrlO4kOezdh33Sm+xBW1vmHwpM0MvJpUCE3gVb/AGDC1flHvuyrXMSydNJO9qgt
         JhPtKJsQtDVwtqlGrCFcdIcGKzuNMAn27QzE9cLxUi2UTvD564InPcceubbX4mxkcfxy
         VzHsqpoahlayfVY8PuCpQYb1fz0fMaZ5j8zjiN2CdYeh4E9Wf1QRsR/s7uxmizshJ6qp
         Hk+5RSXoetNjWFkuxFI3J3kyxq1XRKYZ5WJimvGUkffbvzOgoBJjvesSkbW/TG7LXQtx
         kWw5j239TsYRLxarrges+IKaeXALNqjJYSwfdH9NPNqc5VMWRuhQz8v2fyOT3RIjlfNq
         jllQ==
X-Gm-Message-State: APuU4Z8KrXfWcVelXaL2vEZx1agUThfMP7xKvcTpx8vG60aM0bDGb+qK
	NsW4xfpkjHk8/M3tk2dfAgO1nHkc4pplbqmq7f10StI7/0ZtlXJCIFQuPPpxOWc=
X-Gm-Gg: AZFdTZd9tigYhVJA9ZcM1UEPBMR5Au0JBR6EaCEFju8P00ZCMdZ77UCREJac9KszzyY
	iMd6Je0qCCNYnS4BhY1Cs1jmJ+XBfS17ipM10NGmE1p91A5n3oyb+7HaSAJCxk+dCP0fxPayxME
	ehXBWxuGJjbBUGFlpLlYh5SDXTEifuxwZnqOeECUfMjHt0ud1+GCcBhE+qD/6P7UWpIVogGyZGA
	QFdpKjpbZjjeZ6y61Ogiu9VokmDw/GTxfnH/ycDC/4G4NBw7rRKmoxqBNi0k5w9/GQzIhU5zqJh
	J6PHj/bWOVZUEo3ytFU2uq2+P5TQ1BHwLe/FBb6/0kDp7yAEdVQEM5tWChokqw17M3TzOkf8g1O
	2V7cWM3nq71KSn481bv89F779XZ1/Tw8oYe1oL5YSc7iOReKOa+Zhi8iI1hOAgSebkOfYlu8RL2
	c2WwEgKQKdM9ntNzi9xQ9kkejVjaWQBsvgTA0L1QtB5XOsReMxU75K3CpLE+AURaIdMZAjDMNTW
	5kRK5BdVBXNBy01K2SGP0T2ukXcizpQNm8bK4oRiYqJukpyklyRUq/OgGlTGxttskSUsIpxfc1N
	OokDE77VIQoO91KmtoS7X0xhEvEQ4WE1y5UmyWAXxt7i
X-Received: by 2002:a05:6820:3505:20b0:71a:fb85:d05b with SMTP id 006d021491bc7-71bf207605cmr439498eaf.54.1796354837212;
        Thu, 03 Dec 2026 19:27:17 -0800 (PST)
Received: from github.com ([20.225.245.173])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm1469466eaf.4.2026.12.03.19.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:27:16 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Lin Lei <llleigoing@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261204020611.3657002-1-llleigoing@gmail.com>
References: <20261204020611.3657002-1-llleigoing@gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: check app-limited status on subflow
 sends
Message-ID: <259d7f5c-ffd5-c5e1-1513-4c41a439fcc4@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:27:15 +0000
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

Hi Lin,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline regression:sched-bbr =
regression:sched-rmem(4) regression:sched-serverlim validation:sched-loss =
=E2=9A=A0=EF=B8=8F  (4 improvements, 69 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/472518=
81048

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/8a19b6ae60ea
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1231305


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
