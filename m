Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028879;
	b=KGP2i6jtB50QW6rpUQ7bv8VBj0nM/R4TFBHhzt+jzGu4qU2r+JHTBIe4gTBxZ59d/aCD
	 qdvMmywhHJxmkgh0vJDXiN1Ey+d73woJUnLxuFnutUnF2Xt6OXL5SvlBMpHoF/T+bjv86
	 effJ8YC2T0vsyTZn3KJ37CHU8QIU5yVBmXSOYZo4Y+/ZtNgIc40Ns70U7LNEG7QG/+EbM
	 HVTb3XIah0Ix+Rbvs1vehptRBVWYiI133G4i7meg82SrhT4MFz0gwMHSSBguc0yQDa5s8
	 nAdMIpvHDdTuytwLzwDftWhqSG9LBx5L8n04PB4vtDLikcCbs8VjN1oJRm92oPx0ORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=IH7CC2eOolofotWjtm3Fj28kOd3AOJhblOYI3qe37Yo=;
	b=lsxtk3+WAI69JmHC8YumYlha7qdf+QbzXRmjbtZEm2KANY5qwgDuNsanBLxubV+LDuiI
	 8WoBTf6be2fESCQlVO5OlPrzIx6yc3qLyoAZThf6TW06nn4er9HeZFMXkuKg8kcWoXcNY
	 RQWxm/WnHAZ3tQanJ7Zefpv6sxZt6uIRyjDYFHerbx+WPhzUO5H1V+e0wj1eIkwpHz97B
	 Yw+6iohyXh9XJNt8I3cZd9fIGGZvU2Wtn9ztxC2r41P4z5DcMKu0ElNosKzGKMLBZt7up
	 QXxq47E3IbmQn24IN2s0SEJkJYrq80Cc8LQcgUYxeySqUCCJNJBLIELTD7L53ijMEbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bFE9ygh;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23F3606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 12:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E23F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bFE9ygh
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5603d476bc8so18950541cf.1
        for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 04:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028878; x=1798633678; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IH7CC2eOolofotWjtm3Fj28kOd3AOJhblOYI3qe37Yo=;
        b=0bFE9yghgOXABgLSIqtk0ZdBBEhUYOfTpk4zJboBsEm6RR/WhpiXj00ls8pnm7tSe2
         6RYs5YAUnpoF5VfoD+xL6w1BWtiMSPQhWxazTvFK19Be9MShaw+Hjgih+iezM7KqFJNa
         cp652VrCkkzFljJgE/y5MBLRZ8/uCKy0zoNcEzNNYMlcif1LyiZe0Ywhac9bXEs7eyrz
         OJe5FIKoq2cKLRDNy8e62NmBoSLylVJKaqkAwDGYa9njED3pEo5DcO154TAiZSPctg+D
         fqJQDO1mFYdkeK8kaZXxqE5aLQSgHJNbCA97PWcTdnr+qtEDq4DBgUDWQkzX/DKdaINP
         CvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028878; x=1798633678;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH7CC2eOolofotWjtm3Fj28kOd3AOJhblOYI3qe37Yo=;
        b=BQjLiqMNUBUuR7itrLgkBaCtxpdCEjSvOO3awO4w9NUBvZ0uMBUTPrqf4WbpJKdPmL
         5RJGWZOA48zMXhom4w+9VWQX63CmBt0ZGl4WB9t/RFbWzAYh+1+M40j/9MR3Bprp2L1O
         MnlBEAzjPmvBSQROPgReCk+epYU1c7lF2+m0NPE0d6L+MusbG1bNwFwJE20MigTQOKmy
         3PfInvwcYaH6ozakXdK2EuPE0oB1+xGnsPu99J0ZYmBh5QyWO31ilKGyWhkisxZwk9zx
         t0zkuL7chgpS3Psrrg5PveGoW8Lr5w6xexO0JqpiMmrkaCmYHSmJektL07blA57qDjGA
         2o1g==
X-Gm-Message-State: AB4q+uFt/2t1Lj0vbLYUBjbp8E4er/JALmKZlGi+fP1NkG3S5D4/Gtu6
	KUAUKc6s3/fUpcPeSVc6Sn5Jua5nShqtuUYMDUcHn51ftk+G/28cIBUSxr51
X-Gm-Gg: AZFdTZdva1VoJNqaADvmRSI/KZpUJEtxpVFcthrgDEoU/KLsBHQiv1yPh3NfCpMlw3E
	lCdVrfnJ9sSrLuEjKc+kRfy6yJXX/goB9j4DJJWC3MYawCkX1w72eXT2OsVq0aYOEVd76n1DHqY
	VcynVVuaq6pBt2YFGplLV27kThwqDqam2WZCMMth3i0T9ADbIzzJ0bWbGEHcfIeTRUxwKdnqiNd
	WkkfaKbQDITd5tiG7btkVG39Jy1hwkTtmxJZaBlYngceny6Nqqq/k6a27hHoZl+zQtuwMYqyQNW
	Kdy9nthSrCA/wwc36hGMhz/3Ryi+yOxFs3phQv5hVVrDnDZdjk1BamXtdKCWqvjrS2PlXOkZiyI
	wUe1r1A5rOXF7VL8pHYXJ17Q+TNaFBEJ/+H969QZVzA/bc7WDXuVK43jqdZcbNxLXBXiV/e/ER7
	5iXQoflNu6q75GkUSXAsZshl2HNi87Gq0MhJwCprktFV2G8Cqm8MtsFud9nvMbKJfb7b1JG5oFh
	UoJ7ujUMq/sY9AgIx/fFNqheiIHnd4aWykMYXfOOWpj1X+uTCGJz8ctVvccCPQCaKZRX8dQGWhw
	WWBQTDxhq1c3kbj2coK1GcEFHMKdEdYMY1iJq9x5la7KA5Fln9HebtZy6WFZZM6SLULwnBFJWKV
	978mZnpDuPF8RBuj8HnZdPA5cr0pSLkUZEJ8=
X-Received: by 2002:a05:622a:14cb:b0:560:4203:6a98 with SMTP id d75a77b69052e-5608f463206mr89998521cf.27.1798028877619;
        Wed, 23 Dec 2026 04:27:57 -0800 (PST)
Received: from github.com (ec2-54-211-170-155.compute-1.amazonaws.com. [54.211.170.155])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm116519521cf.2.2026.12.23.04.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:57 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
Subject: Re: [PATCH mptcp-net mptcp-next v7 0/9] mptcp: reset fully_estab
 after fallback & reject MPJ earlier
Message-ID: <4508a49a-5b65-cfb2-0cfc-5f7a334c2d28@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 23 Dec 2026 12:27:56 +0000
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
- Perf: Unstable: regression:sched-bbr regression:sched-loss(4) =
regression:sched-weak-secondary validation:sched-loss =E2=9A=A0=EF=B8=8F  =
(1 improvements, 58 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/51320510419

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/fe525733e57d
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1252203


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
