Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886730;
	b=GLSLqUCyjhj+3E+hL48jhIIq78g0WI9+rGjC/vK19BkjYFyqBwHTPQewg63kK1Tut9Br
	 up5bnD1qDfYzWefiBLqtWPWF/mcsAsyTf5r1QmPxns9EZoUjG5m4AixVAgR3Ocaq38Kxu
	 7nMiUEOdXgrxNJjkr5vn6i6ZGvgLi7ajM69w4HzoRgXQyrJkKGGDTVADT+H0VtFaobvNG
	 fn1wz54QZLM5OefPTgYrVp4p7rWkYY6l2Uj8h+p1PukPww8aCXNcxp1GSDNRq7JzXeFY5
	 3RYO33ux9uL4s7sH7yyOCazXKhA9cX21xs8xYPuBEHSiHuIZ6uwWv6nbeNJX3MnC6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=LdgIu+luSRQLKN+MX/GwvuVXpDZ6vHK80jtOyZT4nok=;
	b=PIrQhhnvIbUjlX5N0YcgN96QaIlvER3HsIl93LM2rhJ5H1Ar9Wr729sP9HI2YWbPDI6b
	 55WFeraev5FJivouHOmvdztfpdrYlN7vZf8jYwNNLUyoUpeQED0qDflDaZ9Rotb830OhN
	 JVoVLbHyzyeicuVD5TySy8grEfQxNnZPp3iICArgfn76tI9VuWvVrxo61wWPD3bhUr/kM
	 m+SdiNd/jOYLCa+qajRgtMpfYBq0folMkOfa/sy178LcfOgVYjk7R1AQSR5vSgYuEHV0C
	 fz0UJx7iT2bbYGPJTULmqPXFpPoQhTMSgBrtJdaVkA7FyYTZCyG+v+Bs/PgzgA+53XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTZ9HNMq;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D476606A334
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 20:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D476606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTZ9HNMq
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f56acfa9beso1035625ad.0
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 12:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797886730; x=1798491530; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LdgIu+luSRQLKN+MX/GwvuVXpDZ6vHK80jtOyZT4nok=;
        b=cTZ9HNMquzY5EfPjTBeWfzByyrtvFwqAmaHJ1hIK49V3MFgynGKqwksYPuJcoqyPhk
         fqh64lTl3fsct6ooeTYbGDZPa0j9fNmUKx4jVLa26xJQYZXnUSA7/IPFuC4TL62vBbd0
         5xM4fHPtViI1uwNaY+ezeD7Pne8SJhAK/Y8pWDcC6oys2i3JuBnPBtT+90s6WwHxCMHt
         PkiIoA791RJntTAnXC//l+Uid8DuRS1WiSrl6i+osqTTls/tRDLuzyv6TE3xluIOsyZ8
         /CkS115kNipFu1kLRp5QdXxnZJVI3qUvQsbK10mplgETS0l6Bz9/+eOIgIcnLXfNJDJR
         chyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886730; x=1798491530;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LdgIu+luSRQLKN+MX/GwvuVXpDZ6vHK80jtOyZT4nok=;
        b=CvqMFPMyJDl4Hv4G4vsjLtthQRzWgY4Pu5Cf4HovtVKo3wvj8CVv1Jw96saQtp1gX9
         hTYXoxcSkNpkEDWpsYC0Ya48pcL1kfY9XssUj25xVFUinlLClAkoUgyBWR5BcoMIBwxa
         jDkZ+FHKNq/0HXBL9uA80M85llvxL4tt6+tG+cDHDCk0cZ7Sd7Tkd7VOc0Gl4wt6YtM0
         5RKMg1joQoBF/emq8+ahoiXeppurlB5NBdrGkG8F2z0w5lVOKBWAIIFpXQOOD+qM48Mn
         pkFKKJj/bkGhGdpVl0ZYJbEn6sw2XL/EjybhXUzqmDzJfMGLHqq0645HWEUKRW7VSkw9
         G54g==
X-Gm-Message-State: AB4q+uEyprHWMhZsMLC6Sg5rPFv145MS4VFLmq6dYNSy6avkosJXv4o6
	QXxVpgVvTNdV3ZZNOUaJD3ap55Ui2xdKfuO2puxIOpV3T8zXAAoy0mM=
X-Gm-Gg: AZFdTZcfJ/K/o3mMNcb4JbxqHZOv/UjNEzq56l1jUs/Rs9NSAY4jsIpMIE2wGkbIZIi
	ic2aC3/1Zj3DAp1DC5NfavHoCv6OnPiB/tdBlyQGy04eEf+jk/O6BI7Qfda9pE6245/rRQc7FK4
	USDigg6YQDpowKx7g306Q9PWncdUKROmPgAR2uC1Y/UZhOq2+HnHCFbPJ4fi+MpUGeVGrpw5xH4
	/XSVrd5WT6Cc4mwHXBr6TX5GbkfRYBfaKo7GsyXsE1KZWIbl+z2kK/ggex5p9CO1F7y0j1+V0Iz
	2KKvXoqlkPSor7vPSshly2+WxecI9NiR/+BuDzMaOZwvVg7IIbgPRgYmezJECRTdqVRjuDXoh89
	Q9gJ6JTib+yiQXPdSumwrcusFDgoLwHXaRIj0dwA8yVp6qxlRHdGvRMIVsQFsk1bRD67iV0v75E
	PDSIPlaS3k0LRSlRuwlvPXU7ZPbnh2NSuXgLGOtpfumy91vNDwEg8IyL2Y2MDrATBYKY2o6HdqX
	waFaXZrNjEOil+m4vqcfmCWRJlp+S5Qcxb12IBhzedggaBvbcu3L0hfvxQDMEOmzCxZV8q/pK8I
	qn2IyqHcz/K7cQXIMIX9bQSgUN3Lg9u91dkJuek6wW33FXfO0sd7kNnsZAbz/QYK
X-Received: by 2002:a17:902:cf12:b0:2f7:317a:4b16 with SMTP id d9443c01a7336-2f7317a4b90mr31721235ad.9.1797886729688;
        Mon, 21 Dec 2026 12:58:49 -0800 (PST)
Received: from github.com ([52.250.213.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm52222075ad.60.2026.12.21.12.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:58:49 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: whipsee@icloud.com
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in
 subflow_get_info()
Message-ID: <4f98e80f-3ad1-dc49-3025-24301683503e@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 20:58:48 +0000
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

Hi whipsee@icloud.com,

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
- Perf: Unstable: regression:sched-baselin=
e regression:sched-mem-pressure(4) regression:sched-serverlim =
=E2=9A=A0=EF=B8=8F  (1 improvements, 113 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/508878=
71166

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/5e8d3d81e927
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1250616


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
